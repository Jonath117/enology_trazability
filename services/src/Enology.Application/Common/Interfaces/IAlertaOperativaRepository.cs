using Enology.Application.Features.Fermentation;
using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public interface IAlertaOperativaRepository
{
    Task<IReadOnlyList<OperationalAlertDto>> ListAsync(
        Guid? loteVinoId = null,
        bool? soloPendientes = null,
        CancellationToken cancellationToken = default);

    Task<AlertaOperativa?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default);

    Task<OperationalAlertDto?> GetDtoByIdAsync(Guid id, CancellationToken cancellationToken = default);

    Task AddRangeAsync(IEnumerable<AlertaOperativa> alerts, CancellationToken cancellationToken = default);

    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}
