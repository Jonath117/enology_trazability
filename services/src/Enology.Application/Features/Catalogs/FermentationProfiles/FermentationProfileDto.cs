using Enology.Domain.Entities;
using Enology.Domain.Enums;

namespace Enology.Application.Features.Catalogs.FermentationProfiles;

public sealed record FermentationProfileDto(
    Guid Id,
    string NombrePerfil,
    string EstiloVino,
    decimal TempMinC,
    decimal TempMaxC,
    decimal DeltaDensidadMinDiaria,
    int FrecuenciaMedicionHoras,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc)
{
    public static FermentationProfileDto FromEntity(ParametroFermentacion entity) => new(
        entity.Id,
        entity.NombrePerfil,
        entity.EstiloVino.ToDatabaseValue(),
        entity.TempMinC,
        entity.TempMaxC,
        entity.DeltaDensidadMinDiaria,
        entity.FrecuenciaMedicionHoras,
        entity.CreatedAtUtc,
        entity.UpdatedAtUtc);
}
