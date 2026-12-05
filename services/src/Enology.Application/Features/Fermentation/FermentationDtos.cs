using Enology.Domain.Entities;
using Enology.Domain.Enums;

namespace Enology.Application.Features.Fermentation;

public sealed record FermentationReadingDto(
    Guid Id,
    Guid LoteVinoId,
    Guid UsuarioId,
    DateTimeOffset FechaMedicion,
    decimal TemperaturaC,
    decimal DensidadGl,
    bool FrioActivado,
    decimal? PhLaboratorio,
    decimal? AcidezTotalGl,
    decimal? AcidezVolatilGl,
    decimal? AzucarResidualGl,
    string? Observaciones)
{
    public static FermentationReadingDto FromEntity(MedicionFermentacion entity) => new(
        entity.Id,
        entity.LoteVinoId,
        entity.UsuarioId,
        entity.FechaMedicionUtc,
        entity.TemperaturaC,
        entity.DensidadGl,
        entity.FrioActivado,
        entity.PhLaboratorio,
        entity.AcidezTotalGl,
        entity.AcidezVolatilGl,
        entity.AzucarResidualGl,
        entity.Observaciones);
}

public sealed record OperationalAlertDto(
    Guid Id,
    Guid? MedicionFermentacionId,
    Guid? LoteVinoId,
    string? CodigoLote,
    string TipoAlerta,
    string Severidad,
    string Mensaje,
    string AccionSugerida,
    DateTimeOffset FechaGeneracion,
    bool Atendida,
    DateTimeOffset UpdatedAt)
{
    public static OperationalAlertDto FromEntity(
        AlertaOperativa entity,
        Guid? loteVinoId = null,
        string? codigoLote = null) => new(
        entity.Id,
        entity.MedicionFermentacionId,
        loteVinoId,
        codigoLote,
        entity.TipoAlerta.ToDatabaseValue(),
        entity.Severidad.ToDatabaseValue(),
        entity.Mensaje,
        entity.AccionSugerida,
        entity.FechaGeneracionUtc,
        entity.Atendida,
        entity.UpdatedAtUtc);
}

public sealed record RecordFermentationReadingResultDto(
    FermentationReadingDto Reading,
    bool DensityIncreaseWarning,
    IReadOnlyList<OperationalAlertDto> GeneratedAlerts);
