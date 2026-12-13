using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using Enology.Application.Common.Exceptions;
using Enology.Application.Features.Sync;
using MediatR;
using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Mvc;

namespace Enology.Api.Endpoints;

public static class SyncEndpoints
{
    public static IEndpointRouteBuilder MapSyncEndpoints(this IEndpointRouteBuilder endpoints)
    {
        var group = endpoints.MapGroup("/api/sync")
            .WithTags("Sync")
            .RequireAuthorization();

        group.MapPost("/push", PushAsync)
            .WithName("SyncPush")
            .Produces<SyncPushResponseDto>(StatusCodes.Status200OK)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status401Unauthorized);

        group.MapGet("/pull", PullAsync)
            .WithName("SyncPull")
            .Produces<SyncPullResponseDto>(StatusCodes.Status200OK)
            .ProducesProblem(StatusCodes.Status401Unauthorized);

        return endpoints;
    }

    private static async Task<Ok<SyncPushResponseDto>> PushAsync(
        SyncPushRequestDto request,
        ClaimsPrincipal user,
        ISender sender,
        CancellationToken cancellationToken)
    {
        if (!Guid.TryParse(user.FindFirstValue(JwtRegisteredClaimNames.Sub), out var actorUserId))
        {
            throw new UnauthorizedException("AUTH_INVALID_SUBJECT", "Token sin identificador de usuario válido.");
        }

        var actorRole = user.FindFirstValue("role") ?? string.Empty;
        var response = await sender.Send(
            new PushSyncBatchCommand(request.DeviceId, request.Changes, actorUserId, actorRole),
            cancellationToken);

        return TypedResults.Ok(response);
    }

    private static async Task<Ok<SyncPullResponseDto>> PullAsync(
        [FromQuery] DateTimeOffset? since,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var response = await sender.Send(new PullSyncChangesQuery(since), cancellationToken);
        return TypedResults.Ok(response);
    }
}
