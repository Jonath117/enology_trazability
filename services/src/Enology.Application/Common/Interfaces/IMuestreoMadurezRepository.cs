using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public interface IMuestreoMadurezRepository
{
    Task<IReadOnlyList<MuestreoMadurez>> ListAsync(
        Guid? parcelaId = null,
        CancellationToken cancellationToken = default);

    Task<MuestreoMadurez?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default);

    Task AddAsync(MuestreoMadurez muestreo, CancellationToken cancellationToken = default);

    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}
