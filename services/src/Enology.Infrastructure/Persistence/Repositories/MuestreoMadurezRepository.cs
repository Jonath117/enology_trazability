using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence.Repositories;

public sealed class MuestreoMadurezRepository(EnologyDbContext dbContext) : IMuestreoMadurezRepository
{
    public async Task<IReadOnlyList<MuestreoMadurez>> ListAsync(
        Guid? parcelaId = null,
        CancellationToken cancellationToken = default)
    {
        var query = dbContext.MuestreosMadurez.AsNoTracking();
        if (parcelaId.HasValue)
        {
            query = query.Where(m => m.ProveedorParcelaId == parcelaId.Value);
        }

        return await query
            .OrderByDescending(m => m.FechaMuestreoUtc)
            .ToListAsync(cancellationToken);
    }

    public Task<MuestreoMadurez?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
    {
        return dbContext.MuestreosMadurez
            .FirstOrDefaultAsync(m => m.Id == id, cancellationToken);
    }

    public async Task AddAsync(MuestreoMadurez muestreo, CancellationToken cancellationToken = default)
    {
        await dbContext.MuestreosMadurez.AddAsync(muestreo, cancellationToken);
    }

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        return dbContext.SaveChangesAsync(cancellationToken);
    }
}
