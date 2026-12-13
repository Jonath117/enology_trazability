using Enology.Domain.Entities;

namespace Enology.Application.Features.HarvestReception.Parcelas;

public sealed record ParcelaDto(
    Guid Id,
    string NombreProveedor,
    string CodigoParcela,
    string UbicacionVinedo,
    string VariedadPrincipal,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc)
{
    public static ParcelaDto FromEntity(ProveedorParcela entity) => new(
        entity.Id,
        entity.NombreProveedor,
        entity.CodigoParcela,
        entity.UbicacionVinedo,
        entity.VariedadPrincipal,
        entity.CreatedAtUtc,
        entity.UpdatedAtUtc);
}
