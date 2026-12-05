using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using Enology.Application.Features.Identity.Login;
using MediatR;
using Microsoft.AspNetCore.Http.HttpResults;

namespace Enology.Api.Endpoints;

public static class AuthEndpoints
{
    public sealed record LoginRequest(string Correo, string Password);

    public sealed record CurrentUserResponse(string? Id, string? Correo, string? Nombre, string? Rol);

    public static IEndpointRouteBuilder MapAuthEndpoints(this IEndpointRouteBuilder endpoints)
    {
        var group = endpoints.MapGroup("/api/auth")
            .WithTags("Auth");

        group.MapPost("/login", LoginAsync)
            .AllowAnonymous()
            .WithName("AuthLogin")
            .Produces<LoginResponse>(StatusCodes.Status200OK)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status401Unauthorized);

        group.MapGet("/me", GetCurrentUser)
            .RequireAuthorization()
            .WithName("AuthMe")
            .Produces<CurrentUserResponse>(StatusCodes.Status200OK)
            .ProducesProblem(StatusCodes.Status401Unauthorized);

        return endpoints;
    }

    private static async Task<Ok<LoginResponse>> LoginAsync(
        LoginRequest request,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var response = await sender.Send(new LoginCommand(request.Correo, request.Password), cancellationToken);
        return TypedResults.Ok(response);
    }

    private static Ok<CurrentUserResponse> GetCurrentUser(ClaimsPrincipal user)
    {
        return TypedResults.Ok(new CurrentUserResponse(
            Id: user.FindFirstValue(JwtRegisteredClaimNames.Sub),
            Correo: user.FindFirstValue(JwtRegisteredClaimNames.Email),
            Nombre: user.FindFirstValue(JwtRegisteredClaimNames.Name),
            Rol: user.FindFirstValue("role")));
    }
}
