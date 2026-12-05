using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence.Repositories;

public sealed class LoteVinoRepository(EnologyDbContext dbContext) : ILoteVinoRepository
{
    public Task<bool> ExistsByCodigoYCampanaAsync(
        string codigoLote,
        int anioCampana,
        CancellationToken cancellationToken = default)
    {
        var normalized = codigoLote.Trim();
        return dbContext.LotesVino
            .IgnoreQueryFilters()
            .AnyAsync(l => l.AnioCampana == anioCampana && EF.Functions.ILike(l.CodigoLote, normalized), cancellationToken);
    }

    public async Task AddAsync(LoteVino lote, CancellationToken cancellationToken = default)
    {
        await dbContext.LotesVino.AddAsync(lote, cancellationToken);
    }
}
