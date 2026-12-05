using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence.Repositories;

public sealed class ParametroFermentacionRepository(EnologyDbContext dbContext)
    : IParametroFermentacionRepository
{
    public async Task<IReadOnlyList<ParametroFermentacion>> ListAsync(CancellationToken cancellationToken = default)
    {
        return await dbContext.ParametrosFermentacion
            .AsNoTracking()
            .OrderBy(p => p.NombrePerfil)
            .ToListAsync(cancellationToken);
    }

    public Task<ParametroFermentacion?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
    {
        return dbContext.ParametrosFermentacion
            .FirstOrDefaultAsync(p => p.Id == id, cancellationToken);
    }

    public Task<bool> ExistsByNombreAsync(string nombrePerfil, CancellationToken cancellationToken = default)
    {
        var normalized = nombrePerfil.Trim();
        return dbContext.ParametrosFermentacion
            .IgnoreQueryFilters()
            .AnyAsync(p => EF.Functions.ILike(p.NombrePerfil, normalized), cancellationToken);
    }

    public async Task AddAsync(ParametroFermentacion parametro, CancellationToken cancellationToken = default)
    {
        await dbContext.ParametrosFermentacion.AddAsync(parametro, cancellationToken);
    }

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        return dbContext.SaveChangesAsync(cancellationToken);
    }
}
