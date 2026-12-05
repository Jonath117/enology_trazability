using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public interface IMedicionFermentacionRepository
{
    Task<IReadOnlyList<MedicionFermentacion>> ListByLoteAsync(
        Guid loteVinoId,
        CancellationToken cancellationToken = default);

    Task AddAsync(MedicionFermentacion medicion, CancellationToken cancellationToken = default);

    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}
