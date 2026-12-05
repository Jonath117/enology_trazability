using Enology.Application.Common.Interfaces;
using Enology.Application.Features.Fermentation;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence.Repositories;

public sealed class AlertaOperativaRepository(EnologyDbContext dbContext)
    : IAlertaOperativaRepository
{
    public async Task<IReadOnlyList<OperationalAlertDto>> ListAsync(
        Guid? loteVinoId = null,
        bool? soloPendientes = null,
        CancellationToken cancellationToken = default)
    {
        var query =
            from a in dbContext.AlertasOperativas.AsNoTracking()
            join m in dbContext.MedicionesFermentacion.AsNoTracking()
                on a.MedicionFermentacionId equals m.Id into mj
            from m in mj.DefaultIfEmpty()
            join l in dbContext.LotesVino.AsNoTracking()
                on m.LoteVinoId equals l.Id into lj
            from l in lj.DefaultIfEmpty()
            select new
            {
                Alert = a,
                LoteVinoId = m != null ? (Guid?)m.LoteVinoId : null,
                CodigoLote = l != null ? l.CodigoLote : null
            };

        if (loteVinoId.HasValue)
        {
            query = query.Where(x => x.LoteVinoId == loteVinoId.Value);
        }

        if (soloPendientes == true)
        {
            query = query.Where(x => !x.Alert.Atendida);
        }

        var rows = await query
            .OrderBy(x => x.Alert.Atendida)
            .ThenByDescending(x => x.Alert.FechaGeneracionUtc)
            .ToListAsync(cancellationToken);

        return rows
            .Select(x => OperationalAlertDto.FromEntity(x.Alert, x.LoteVinoId, x.CodigoLote))
            .ToList();
    }

    public Task<AlertaOperativa?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
    {
        return dbContext.AlertasOperativas
            .FirstOrDefaultAsync(a => a.Id == id, cancellationToken);
    }

    public async Task<OperationalAlertDto?> GetDtoByIdAsync(Guid id, CancellationToken cancellationToken = default)
    {
        var row = await (
            from a in dbContext.AlertasOperativas.AsNoTracking()
            where a.Id == id
            join m in dbContext.MedicionesFermentacion.AsNoTracking()
                on a.MedicionFermentacionId equals m.Id into mj
            from m in mj.DefaultIfEmpty()
            join l in dbContext.LotesVino.AsNoTracking()
                on m.LoteVinoId equals l.Id into lj
            from l in lj.DefaultIfEmpty()
            select new
            {
                Alert = a,
                LoteVinoId = m != null ? (Guid?)m.LoteVinoId : null,
                CodigoLote = l != null ? l.CodigoLote : null
            }).FirstOrDefaultAsync(cancellationToken);

        return row is null
            ? null
            : OperationalAlertDto.FromEntity(row.Alert, row.LoteVinoId, row.CodigoLote);
    }

    public async Task AddRangeAsync(IEnumerable<AlertaOperativa> alerts, CancellationToken cancellationToken = default)
    {
        await dbContext.AlertasOperativas.AddRangeAsync(alerts, cancellationToken);
    }

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        return dbContext.SaveChangesAsync(cancellationToken);
    }
}
