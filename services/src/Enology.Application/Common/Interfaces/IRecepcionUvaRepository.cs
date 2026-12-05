using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public interface IRecepcionUvaRepository
{
    Task<IReadOnlyList<RecepcionUva>> ListAsync(CancellationToken cancellationToken = default);

    Task<RecepcionUva?> GetByIdWithPesadasAsync(Guid id, CancellationToken cancellationToken = default);

    Task<int> CountByMuestreoMadurezIdAsync(Guid muestreoMadurezId, CancellationToken cancellationToken = default);

    Task AddAsync(RecepcionUva recepcion, CancellationToken cancellationToken = default);

    Task AddPesadaAsync(PesadaRecepcion pesada, CancellationToken cancellationToken = default);

    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}
