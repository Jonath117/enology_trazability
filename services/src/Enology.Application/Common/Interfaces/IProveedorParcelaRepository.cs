using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public interface IProveedorParcelaRepository
{
    Task<IReadOnlyList<ProveedorParcela>> ListAsync(CancellationToken cancellationToken = default);

    Task<ProveedorParcela?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default);

    Task<bool> ExistsByCodigoAsync(string codigoParcela, CancellationToken cancellationToken = default);

    Task AddAsync(ProveedorParcela parcela, CancellationToken cancellationToken = default);

    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}
