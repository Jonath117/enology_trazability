using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using Enology.Application.Features.Identity.Users;
using MediatR;
using Microsoft.AspNetCore.Http.HttpResults;

namespace Enology.Api.Endpoints;

public static class UsersEndpoints
{
    public sealed record CreateUserRequest(
        string Nombre,
        string Apellido,
        string Correo,
        string Password,
        string Rol,
        bool RequiereCambioPassword = true);

    public sealed record UpdateUserStatusRequest(string Estado);

    public static IEndpointRouteBuilder MapUsersEndpoints(this IEndpointRouteBuilder endpoints)
    {
        var group = endpoints.MapGroup("/api/users")
            .WithTags("Users")
            .RequireAuthorization(policy => policy.RequireRole("ENOLOGO_JEFE"));

        group.MapGet("/", ListUsersAsync)
            .WithName("ListUsers")
            .Produces<IReadOnlyList<UserDto>>(StatusCodes.Status200OK)
            .ProducesProblem(StatusCodes.Status401Unauthorized)
            .ProducesProblem(StatusCodes.Status403Forbidden);

        group.MapPost("/", CreateUserAsync)
            .WithName("CreateUser")
            .Produces<UserDto>(StatusCodes.Status201Created)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status401Unauthorized)
            .ProducesProblem(StatusCodes.Status403Forbidden)
            .ProducesProblem(StatusCodes.Status409Conflict)
            .ProducesProblem(StatusCodes.Status422UnprocessableEntity);

        group.MapPatch("/{id:guid}/status", UpdateUserStatusAsync)
            .WithName("UpdateUserStatus")
            .Produces<UserDto>(StatusCodes.Status200OK)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status401Unauthorized)
            .ProducesProblem(StatusCodes.Status403Forbidden)
            .ProducesProblem(StatusCodes.Status404NotFound)
            .ProducesProblem(StatusCodes.Status422UnprocessableEntity);

        return endpoints;
    }

    private static async Task<Ok<IReadOnlyList<UserDto>>> ListUsersAsync(
        ISender sender,
        CancellationToken cancellationToken)
    {
        var users = await sender.Send(new ListUsersQuery(), cancellationToken);
        return TypedResults.Ok(users);
    }

    private static async Task<Created<UserDto>> CreateUserAsync(
        CreateUserRequest request,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var created = await sender.Send(
            new CreateUserCommand(
                request.Nombre,
                request.Apellido,
                request.Correo,
                request.Password,
                request.Rol,
                request.RequiereCambioPassword),
            cancellationToken);

        return TypedResults.Created($"/api/users/{created.Id}", created);
    }

    private static async Task<Ok<UserDto>> UpdateUserStatusAsync(
        Guid id,
        UpdateUserStatusRequest request,
        ClaimsPrincipal user,
        ISender sender,
        CancellationToken cancellationToken)
    {
        Guid? actorUserId = Guid.TryParse(user.FindFirstValue(JwtRegisteredClaimNames.Sub), out var parsed)
            ? parsed
            : null;

        var updated = await sender.Send(
            new UpdateUserStatusCommand(id, request.Estado, actorUserId),
            cancellationToken);

        return TypedResults.Ok(updated);
    }
}
