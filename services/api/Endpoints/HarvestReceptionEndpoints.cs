using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using Enology.Application.Common.Exceptions;
using Enology.Application.Features.HarvestReception.MaturitySamples;
using Enology.Application.Features.HarvestReception.Parcelas;
using Enology.Application.Features.HarvestReception.Receptions;
using MediatR;
using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Mvc;

namespace Enology.Api.Endpoints;

public static class HarvestReceptionEndpoints
{
    public sealed record CreateParcelaRequest(
        string NombreProveedor,
        string CodigoParcela,
        string UbicacionVinedo,
        string VariedadPrincipal);

    public sealed record CreateMaturitySampleRequest(
        Guid ProveedorParcelaId,
        decimal GradosBrix,
        decimal Ph,
        decimal AcidezTotalGl,
        string EstadoSanitario,
        bool AutorizadoCosecha = false,
        string? Observaciones = null,
        DateTimeOffset? FechaMuestreoUtc = null);

    public sealed record AuthorizeHarvestRequest(bool Autorizado);

    public sealed record OpenReceptionRequest(
        Guid ProveedorParcelaId,
        string ModoPesaje,
        string TipoContenedor,
        decimal TaraReferenciaContenedorKg,
        Guid? MuestreoMadurezId = null);

    public sealed record AddWeighingRequest(
        int UnidadesEnPesada,
        decimal InputPesoKg,
        decimal? TaraAplicadaKg = null);

    public sealed record CloseReceptionRequest(
        Guid RecipienteId,
        Guid ParametroFermentacionId,
        string CodigoLote,
        decimal BrixIngreso,
        decimal PhIngreso,
        decimal? AcidezIngresoGl,
        decimal MostoLitros,
        string? EstadoSanitario = null);

    public static IEndpointRouteBuilder MapHarvestReceptionEndpoints(this IEndpointRouteBuilder endpoints)
    {
        var group = endpoints.MapGroup("/api/harvest")
            .WithTags("Harvest & Reception");

        group.MapGet("/parcelas", ListParcelasAsync)
            .RequireAuthorization()
            .WithName("ListParcelas")
            .Produces<IReadOnlyList<ParcelaDto>>(StatusCodes.Status200OK);

        group.MapPost("/parcelas", CreateParcelaAsync)
            .RequireAuthorization(p => p.RequireRole("ENOLOGO_JEFE"))
            .WithName("CreateParcela")
            .Produces<ParcelaDto>(StatusCodes.Status201Created)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status403Forbidden)
            .ProducesProblem(StatusCodes.Status409Conflict);

        group.MapGet("/maturity-samples", ListMaturitySamplesAsync)
            .RequireAuthorization()
            .WithName("ListMaturitySamples")
            .Produces<IReadOnlyList<MaturitySampleDto>>(StatusCodes.Status200OK);

        group.MapPost("/maturity-samples", CreateMaturitySampleAsync)
            .RequireAuthorization()
            .WithName("CreateMaturitySample")
            .Produces<MaturitySampleDto>(StatusCodes.Status201Created)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status404NotFound)
            .ProducesProblem(StatusCodes.Status422UnprocessableEntity);

        group.MapPatch("/maturity-samples/{id:guid}/authorize", AuthorizeHarvestAsync)
            .RequireAuthorization(p => p.RequireRole("ENOLOGO_JEFE"))
            .WithName("AuthorizeHarvest")
            .Produces<MaturitySampleDto>(StatusCodes.Status200OK)
            .ProducesProblem(StatusCodes.Status403Forbidden)
            .ProducesProblem(StatusCodes.Status404NotFound)
            .ProducesProblem(StatusCodes.Status409Conflict);

        group.MapGet("/receptions", ListReceptionsAsync)
            .RequireAuthorization()
            .WithName("ListReceptions")
            .Produces<IReadOnlyList<ReceptionDto>>(StatusCodes.Status200OK);

        group.MapPost("/receptions", OpenReceptionAsync)
            .RequireAuthorization()
            .WithName("OpenReception")
            .Produces<ReceptionDto>(StatusCodes.Status201Created)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status404NotFound);

        group.MapPost("/receptions/{id:guid}/weighings", AddWeighingAsync)
            .RequireAuthorization()
            .WithName("AddReceptionWeighing")
            .Produces<ReceptionDto>(StatusCodes.Status200OK)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status404NotFound)
            .ProducesProblem(StatusCodes.Status422UnprocessableEntity);

        group.MapPost("/receptions/{id:guid}/close", CloseReceptionAsync)
            .RequireAuthorization()
            .WithName("CloseReceptionAndEncubar")
            .Produces<CloseReceptionResponse>(StatusCodes.Status200OK)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status404NotFound)
            .ProducesProblem(StatusCodes.Status409Conflict)
            .ProducesProblem(StatusCodes.Status422UnprocessableEntity);

        return endpoints;
    }

    private static async Task<Ok<IReadOnlyList<ParcelaDto>>> ListParcelasAsync(
        ISender sender,
        CancellationToken cancellationToken)
    {
        return TypedResults.Ok(await sender.Send(new ListParcelasQuery(), cancellationToken));
    }

    private static async Task<Created<ParcelaDto>> CreateParcelaAsync(
        CreateParcelaRequest request,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var created = await sender.Send(
            new CreateParcelaCommand(
                request.NombreProveedor,
                request.CodigoParcela,
                request.UbicacionVinedo,
                request.VariedadPrincipal),
            cancellationToken);
        return TypedResults.Created($"/api/harvest/parcelas/{created.Id}", created);
    }

    private static async Task<Ok<IReadOnlyList<MaturitySampleDto>>> ListMaturitySamplesAsync(
        [FromQuery] Guid? parcelaId,
        ISender sender,
        CancellationToken cancellationToken)
    {
        return TypedResults.Ok(await sender.Send(new ListMaturitySamplesQuery(parcelaId), cancellationToken));
    }

    private static async Task<Created<MaturitySampleDto>> CreateMaturitySampleAsync(
        CreateMaturitySampleRequest request,
        ClaimsPrincipal user,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var actorId = ReadActorUserId(user);
        var actorRole = user.FindFirstValue("role") ?? string.Empty;

        var created = await sender.Send(
            new CreateMaturitySampleCommand(
                request.ProveedorParcelaId,
                actorId,
                actorRole,
                request.GradosBrix,
                request.Ph,
                request.AcidezTotalGl,
                request.EstadoSanitario,
                request.AutorizadoCosecha,
                request.Observaciones,
                request.FechaMuestreoUtc),
            cancellationToken);

        return TypedResults.Created($"/api/harvest/maturity-samples/{created.Id}", created);
    }

    private static async Task<Ok<MaturitySampleDto>> AuthorizeHarvestAsync(
        Guid id,
        AuthorizeHarvestRequest request,
        ISender sender,
        CancellationToken cancellationToken)
    {
        return TypedResults.Ok(
            await sender.Send(new AuthorizeHarvestCommand(id, request.Autorizado), cancellationToken));
    }

    private static async Task<Ok<IReadOnlyList<ReceptionDto>>> ListReceptionsAsync(
        ISender sender,
        CancellationToken cancellationToken)
    {
        return TypedResults.Ok(await sender.Send(new ListReceptionsQuery(), cancellationToken));
    }

    private static async Task<Created<ReceptionDto>> OpenReceptionAsync(
        OpenReceptionRequest request,
        ClaimsPrincipal user,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var actorId = ReadActorUserId(user);
        var created = await sender.Send(
            new OpenReceptionCommand(
                request.ProveedorParcelaId,
                actorId,
                request.ModoPesaje,
                request.TipoContenedor,
                request.TaraReferenciaContenedorKg,
                request.MuestreoMadurezId),
            cancellationToken);
        return TypedResults.Created($"/api/harvest/receptions/{created.Id}", created);
    }

    private static async Task<Ok<ReceptionDto>> AddWeighingAsync(
        Guid id,
        AddWeighingRequest request,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var updated = await sender.Send(
            new AddWeighingCommand(
                id,
                request.UnidadesEnPesada,
                request.InputPesoKg,
                request.TaraAplicadaKg),
            cancellationToken);
        return TypedResults.Ok(updated);
    }

    private static async Task<Ok<CloseReceptionResponse>> CloseReceptionAsync(
        Guid id,
        CloseReceptionRequest request,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var result = await sender.Send(
            new CloseReceptionAndEncubarCommand(
                id,
                request.RecipienteId,
                request.ParametroFermentacionId,
                request.CodigoLote,
                request.BrixIngreso,
                request.PhIngreso,
                request.AcidezIngresoGl,
                request.MostoLitros,
                request.EstadoSanitario),
            cancellationToken);
        return TypedResults.Ok(result);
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
