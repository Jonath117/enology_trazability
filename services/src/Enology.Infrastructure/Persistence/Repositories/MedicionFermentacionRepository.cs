using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence.Repositories;

public sealed class MedicionFermentacionRepository(EnologyDbContext dbContext)
    : IMedicionFermentacionRepository
{
    public async Task<IReadOnlyList<MedicionFermentacion>> ListByLoteAsync(
        Guid loteVinoId,
        CancellationToken cancellationToken = default)
    {
        return await dbContext.MedicionesFermentacion
            .AsNoTracking()
            .Where(m => m.LoteVinoId == loteVinoId)
            .OrderBy(m => m.FechaMedicionUtc)
            .ToListAsync(cancellationToken);
    }

    public async Task AddAsync(MedicionFermentacion medicion, CancellationToken cancellationToken = default)
    {
        await dbContext.MedicionesFermentacion.AddAsync(medicion, cancellationToken);
    }

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        return dbContext.SaveChangesAsync(cancellationToken);
    }
}
