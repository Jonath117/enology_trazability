using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public interface IUsuarioRepository
{
    Task<IReadOnlyList<Usuario>> ListAsync(CancellationToken cancellationToken = default);

    Task<Usuario?> GetByCorreoAsync(string correoNormalizado, CancellationToken cancellationToken = default);

    Task<Usuario?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default);

    Task<bool> ExistsByCorreoAsync(string correoNormalizado, CancellationToken cancellationToken = default);

    Task AddAsync(Usuario usuario, CancellationToken cancellationToken = default);

    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}
