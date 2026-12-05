using Enology.Domain.Entities;

namespace Enology.Application.Features.HarvestReception.MaturitySamples;

public sealed record MaturitySampleDto(
    Guid Id,
    Guid ProveedorParcelaId,
    Guid UsuarioId,
    DateTimeOffset FechaMuestreoUtc,
    string VariedadUva,
    decimal GradosBrix,
    decimal Ph,
    decimal AcidezTotalGl,
    string EstadoSanitario,
    bool AutorizadoCosecha,
    string? Observaciones,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc)
{
    public static MaturitySampleDto FromEntity(MuestreoMadurez entity) => new(
        entity.Id,
        entity.ProveedorParcelaId,
        entity.UsuarioId,
        entity.FechaMuestreoUtc,
        entity.VariedadUva,
        entity.GradosBrix,
        entity.Ph,
        entity.AcidezTotalGl,
        entity.EstadoSanitario,
        entity.AutorizadoCosecha,
        entity.Observaciones,
        entity.CreatedAtUtc,
        entity.UpdatedAtUtc);
}
