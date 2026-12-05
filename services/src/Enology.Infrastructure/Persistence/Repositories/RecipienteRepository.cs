using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence.Repositories;

public sealed class RecipienteRepository(EnologyDbContext dbContext) : IRecipienteRepository
{
    public async Task<IReadOnlyList<Recipiente>> ListAsync(CancellationToken cancellationToken = default)
    {
        return await dbContext.Recipientes
            .AsNoTracking()
            .OrderBy(r => r.CodigoRecipiente)
            .ToListAsync(cancellationToken);
    }

    public Task<Recipiente?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
    {
        return dbContext.Recipientes
            .FirstOrDefaultAsync(r => r.Id == id, cancellationToken);
    }

    public Task<bool> ExistsByCodigoAsync(string codigoRecipiente, CancellationToken cancellationToken = default)
    {
        var normalized = codigoRecipiente.Trim();
        return dbContext.Recipientes
            .IgnoreQueryFilters()
            .AnyAsync(r => EF.Functions.ILike(r.CodigoRecipiente, normalized), cancellationToken);
    }

    public async Task AddAsync(Recipiente recipiente, CancellationToken cancellationToken = default)
    {
        await dbContext.Recipientes.AddAsync(recipiente, cancellationToken);
    }

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        return dbContext.SaveChangesAsync(cancellationToken);
    }
}
