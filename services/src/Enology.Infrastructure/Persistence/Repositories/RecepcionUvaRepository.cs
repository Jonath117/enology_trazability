using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence.Repositories;

public sealed class RecepcionUvaRepository(EnologyDbContext dbContext) : IRecepcionUvaRepository
{
    public async Task<IReadOnlyList<RecepcionUva>> ListAsync(CancellationToken cancellationToken = default)
    {
        return await dbContext.RecepcionesUva
            .Include(r => r.Pesadas)
            .AsNoTracking()
            .OrderByDescending(r => r.FechaRecepcionUtc)
            .ToListAsync(cancellationToken);
    }

    public Task<RecepcionUva?> GetByIdWithPesadasAsync(Guid id, CancellationToken cancellationToken = default)
    {
        return dbContext.RecepcionesUva
            .Include(r => r.Pesadas)
            .FirstOrDefaultAsync(r => r.Id == id, cancellationToken);
    }

    public Task<int> CountByMuestreoMadurezIdAsync(Guid muestreoMadurezId, CancellationToken cancellationToken = default)
    {
        return dbContext.RecepcionesUva
            .CountAsync(r => r.MuestreoMadurezId == muestreoMadurezId, cancellationToken);
    }

    public async Task AddAsync(RecepcionUva recepcion, CancellationToken cancellationToken = default)
    {
        await dbContext.RecepcionesUva.AddAsync(recepcion, cancellationToken);
    }

    public async Task AddPesadaAsync(PesadaRecepcion pesada, CancellationToken cancellationToken = default)
    {
        await dbContext.PesadasRecepcion.AddAsync(pesada, cancellationToken);
    }

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        return dbContext.SaveChangesAsync(cancellationToken);
    }
}
