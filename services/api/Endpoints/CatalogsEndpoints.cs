using Enology.Application.Features.Catalogs.FermentationProfiles;
using Enology.Application.Features.Catalogs.Vessels;
using MediatR;
using Microsoft.AspNetCore.Http.HttpResults;

namespace Enology.Api.Endpoints;

public static class CatalogsEndpoints
{
    public sealed record CreateFermentationProfileRequest(
        string NombrePerfil,
        string EstiloVino,
        decimal TempMinC,
        decimal TempMaxC,
        decimal DeltaDensidadMinDiaria,
        int FrecuenciaMedicionHoras);

    public sealed record CreateVesselRequest(
        string CodigoRecipiente,
        string Tipo,
        string MaterialRoble,
        int CantidadUnidades,
        decimal CapacidadLitros,
        decimal VolumenOcupadoLitros = 0m);

    public static IEndpointRouteBuilder MapCatalogsEndpoints(this IEndpointRouteBuilder endpoints)
    {
        var group = endpoints.MapGroup("/api/catalogs")
            .WithTags("Catalogs");

        group.MapGet("/fermentation-profiles", ListProfilesAsync)
            .RequireAuthorization()
            .WithName("ListFermentationProfiles")
            .Produces<IReadOnlyList<FermentationProfileDto>>(StatusCodes.Status200OK)
            .ProducesProblem(StatusCodes.Status401Unauthorized);

        group.MapPost("/fermentation-profiles", CreateProfileAsync)
            .RequireAuthorization(policy => policy.RequireRole("ENOLOGO_JEFE"))
            .WithName("CreateFermentationProfile")
            .Produces<FermentationProfileDto>(StatusCodes.Status201Created)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status401Unauthorized)
            .ProducesProblem(StatusCodes.Status403Forbidden)
            .ProducesProblem(StatusCodes.Status409Conflict)
            .ProducesProblem(StatusCodes.Status422UnprocessableEntity);

        group.MapGet("/vessels", ListVesselsAsync)
            .RequireAuthorization()
            .WithName("ListVessels")
            .Produces<IReadOnlyList<VesselDto>>(StatusCodes.Status200OK)
            .ProducesProblem(StatusCodes.Status401Unauthorized);

        group.MapPost("/vessels", CreateVesselAsync)
            .RequireAuthorization(policy => policy.RequireRole("ENOLOGO_JEFE"))
            .WithName("CreateVessel")
            .Produces<VesselDto>(StatusCodes.Status201Created)
            .ProducesValidationProblem(StatusCodes.Status400BadRequest)
            .ProducesProblem(StatusCodes.Status401Unauthorized)
            .ProducesProblem(StatusCodes.Status403Forbidden)
            .ProducesProblem(StatusCodes.Status409Conflict)
            .ProducesProblem(StatusCodes.Status422UnprocessableEntity);

        return endpoints;
    }

    private static async Task<Ok<IReadOnlyList<FermentationProfileDto>>> ListProfilesAsync(
        ISender sender,
        CancellationToken cancellationToken)
    {
        var items = await sender.Send(new ListFermentationProfilesQuery(), cancellationToken);
        return TypedResults.Ok(items);
    }

    private static async Task<Created<FermentationProfileDto>> CreateProfileAsync(
        CreateFermentationProfileRequest request,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var created = await sender.Send(
            new CreateFermentationProfileCommand(
                request.NombrePerfil,
                request.EstiloVino,
                request.TempMinC,
                request.TempMaxC,
                request.DeltaDensidadMinDiaria,
                request.FrecuenciaMedicionHoras),
            cancellationToken);

        return TypedResults.Created($"/api/catalogs/fermentation-profiles/{created.Id}", created);
    }

    private static async Task<Ok<IReadOnlyList<VesselDto>>> ListVesselsAsync(
        ISender sender,
        CancellationToken cancellationToken)
    {
        var items = await sender.Send(new ListVesselsQuery(), cancellationToken);
        return TypedResults.Ok(items);
    }

    private static async Task<Created<VesselDto>> CreateVesselAsync(
        CreateVesselRequest request,
        ISender sender,
        CancellationToken cancellationToken)
    {
        var created = await sender.Send(
            new CreateVesselCommand(
                request.CodigoRecipiente,
                request.Tipo,
                request.MaterialRoble,
                request.CantidadUnidades,
                request.CapacidadLitros,
                request.VolumenOcupadoLitros),
            cancellationToken);

        return TypedResults.Created($"/api/catalogs/vessels/{created.Id}", created);
    }
}
