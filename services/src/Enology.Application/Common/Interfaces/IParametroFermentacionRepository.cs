using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public interface IParametroFermentacionRepository
{
    Task<IReadOnlyList<ParametroFermentacion>> ListAsync(CancellationToken cancellationToken = default);

    Task<ParametroFermentacion?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default);

    Task<bool> ExistsByNombreAsync(string nombrePerfil, CancellationToken cancellationToken = default);

    Task AddAsync(ParametroFermentacion parametro, CancellationToken cancellationToken = default);

    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}
