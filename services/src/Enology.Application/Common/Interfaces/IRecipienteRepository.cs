using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public interface IRecipienteRepository
{
    Task<IReadOnlyList<Recipiente>> ListAsync(CancellationToken cancellationToken = default);

    Task<Recipiente?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default);

    Task<bool> ExistsByCodigoAsync(string codigoRecipiente, CancellationToken cancellationToken = default);

    Task AddAsync(Recipiente recipiente, CancellationToken cancellationToken = default);

    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}
