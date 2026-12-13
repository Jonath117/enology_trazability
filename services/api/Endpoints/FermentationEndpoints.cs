using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using Enology.Application.Common.Exceptions;
using Enology.Application.Features.Fermentation;
using MediatR;
using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Mvc;

namespace Enology.Api.Endpoints;

public static class FermentationEndpoints
{
    public sealed record RecordFermentationReadingRequest(
        decimal TemperaturaC,
        decimal DensidadGl,
        bool FrioActivado = false,
        DateTimeOffset? FechaMedicionUtc = null,
        decimal? PhLaboratorio = null,
        decimal? AcidezTotalGl = null,
        decimal? AcidezVolatilGl = null,
        decimal? AzucarResidualGl = null,
        string? Observaciones = null);

    public static IEndpointRouteBuilder MapFermentationEndpoints(this IEndpointRouteBuilder endpoints)
    {
        var group = endpoints.MapGroup("/api/fermentation")
            .WithTags("Fermentation & Alerts");

        group.MapGet("/lots/{lotId:guid}/readings", ListReadingsAsync)
            .RequireAuthorization()
            .WithName("ListFermentationReadings")
            .Produces<IReadOnlyList<FermentationReadingDto>>(StatusCodes.Status200OK)
            .ProducesProblem(StatusCodes.Status401Unauthorized)
            .ProducesProblem(StatusCodes.Status404NotFound);

        group.MapPost("/lots/{lotId:guid}/readings", RecordReadingAsync)
            .RequireAuthorization()
            .WithName("RecordFermentationReading")
            .Produces<RecordFermentationReadingResultDto>(StatusCodes.Status201Created)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status401Unauthorized)
            .ProducesProblem(StatusCodes.Status404NotFound)
            .ProducesProblem(StatusCodes.Status422UnprocessableEntity);

        group.MapGet("/alerts", ListAlertsAsync)
            .RequireAuthorization()
            .WithName("ListOperationalAlerts")
            .Produces<IReadOnlyList<OperationalAlertDto>>(StatusCodes.Status200OK)
            .ProducesProblem(StatusCodes.Status401Unauthorized);

        group.MapPatch("/alerts/{id:guid}/resolve", ResolveAlertAsync)
            .RequireAuthorization()
            .WithName("ResolveOperationalAlert")
            .Produces<OperationalAlertDto>(StatusCodes.Status200OK)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status401Unauthorized)
            .ProducesProblem(StatusCodes.Status404NotFound);

        return endpoints;
    }

    private static async Task<Ok<IReadOnlyList<FermentationReadingDto>>> ListReadingsAsync(
        Guid lotId,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var readings = await sender.Send(new ListFermentationReadingsQuery(lotId), cancellationToken);
        return TypedResults.Ok(readings);
    }

    private static async Task<Created<RecordFermentationReadingResultDto>> RecordReadingAsync(
        Guid lotId,
        RecordFermentationReadingRequest request,
        ClaimsPrincipal user,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var actorId = ReadActorUserId(user);
        var result = await sender.Send(
            new RecordFermentationReadingCommand(
                lotId,
                actorId,
                request.TemperaturaC,
                request.DensidadGl,
                request.FrioActivado,
                request.FechaMedicionUtc,
                request.PhLaboratorio,
                request.AcidezTotalGl,
                request.AcidezVolatilGl,
                request.AzucarResidualGl,
                request.Observaciones),
            cancellationToken);

        return TypedResults.Created($"/api/fermentation/lots/{lotId}/readings/{result.Reading.Id}", result);
    }

    private static async Task<Ok<IReadOnlyList<OperationalAlertDto>>> ListAlertsAsync(
        [FromQuery] Guid? loteVinoId,
        [FromQuery] bool? soloPendientes,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var alerts = await sender.Send(new ListOperationalAlertsQuery(loteVinoId, soloPendientes), cancellationToken);
        return TypedResults.Ok(alerts);
    }

    private static async Task<Ok<OperationalAlertDto>> ResolveAlertAsync(
        Guid id,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var resolved = await sender.Send(new ResolveOperationalAlertCommand(id), cancellationToken);
        return TypedResults.Ok(resolved);
    }

    private static Guid ReadActorUserId(ClaimsPrincipal user)
    {
        if (!Guid.TryParse(user.FindFirstValue(JwtRegisteredClaimNames.Sub), out var actorId))
        {
            throw new UnauthorizedException("AUTH_INVALID_SUBJECT", "Token sin identificador de usuario válido.");
        }
        return actorId;
    }
}
