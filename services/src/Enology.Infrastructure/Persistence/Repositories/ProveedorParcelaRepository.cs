using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence.Repositories;

public sealed class ProveedorParcelaRepository(EnologyDbContext dbContext) : IProveedorParcelaRepository
{
    public async Task<IReadOnlyList<ProveedorParcela>> ListAsync(CancellationToken cancellationToken = default)
    {
        return await dbContext.ProveedoresParcelas
            .AsNoTracking()
            .OrderBy(p => p.CodigoParcela)
            .ToListAsync(cancellationToken);
    }

    public Task<ProveedorParcela?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
    {
        return dbContext.ProveedoresParcelas
            .FirstOrDefaultAsync(p => p.Id == id, cancellationToken);
    }

    public Task<bool> ExistsByCodigoAsync(string codigoParcela, CancellationToken cancellationToken = default)
    {
        var normalized = codigoParcela.Trim();
        return dbContext.ProveedoresParcelas
            .IgnoreQueryFilters()
            .AnyAsync(p => EF.Functions.ILike(p.CodigoParcela, normalized), cancellationToken);
    }

    public async Task AddAsync(ProveedorParcela parcela, CancellationToken cancellationToken = default)
    {
        await dbContext.ProveedoresParcelas.AddAsync(parcela, cancellationToken);
    }

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        return dbContext.SaveChangesAsync(cancellationToken);
    }
}
