using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence.Repositories;

public sealed class UsuarioRepository(EnologyDbContext dbContext) : IUsuarioRepository
{
    public async Task<IReadOnlyList<Usuario>> ListAsync(CancellationToken cancellationToken = default)
    {
        return await dbContext.Usuarios
            .AsNoTracking()
            .OrderBy(u => u.Nombre)
            .ThenBy(u => u.Apellido)
            .ToListAsync(cancellationToken);
    }

    public Task<Usuario?> GetByCorreoAsync(string correoNormalizado, CancellationToken cancellationToken = default)
    {
        return dbContext.Usuarios
            .FirstOrDefaultAsync(u => u.Correo == correoNormalizado, cancellationToken);
    }

    public Task<Usuario?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
    {
        return dbContext.Usuarios
            .FirstOrDefaultAsync(u => u.Id == id, cancellationToken);
    }

    public Task<bool> ExistsByCorreoAsync(string correoNormalizado, CancellationToken cancellationToken = default)
    {
        return dbContext.Usuarios
            .AnyAsync(u => u.Correo == correoNormalizado, cancellationToken);
    }

    public async Task AddAsync(Usuario usuario, CancellationToken cancellationToken = default)
    {
        await dbContext.Usuarios.AddAsync(usuario, cancellationToken);
    }

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        return dbContext.SaveChangesAsync(cancellationToken);
    }
}
