using Enology.Domain.Entities;
using Enology.Domain.Enums;

namespace Enology.Application.Features.Catalogs.Vessels;

public sealed record VesselDto(
    Guid Id,
    string CodigoRecipiente,
    string Tipo,
    string MaterialRoble,
    int CantidadUnidades,
    decimal CapacidadLitros,
    decimal VolumenOcupadoLitros,
    string Estado,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc)
{
    public static VesselDto FromEntity(Recipiente entity) => new(
        entity.Id,
        entity.CodigoRecipiente,
        entity.Tipo.ToDatabaseValue(),
        entity.MaterialRoble.ToDatabaseValue(),
        entity.CantidadUnidades,
        entity.CapacidadLitros,
        entity.VolumenOcupadoLitros,
        entity.Estado.ToDatabaseValue(),
        entity.CreatedAtUtc,
        entity.UpdatedAtUtc);
}
