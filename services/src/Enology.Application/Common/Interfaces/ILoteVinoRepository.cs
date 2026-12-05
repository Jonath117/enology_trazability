using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public interface ILoteVinoRepository
{
    Task<bool> ExistsByCodigoYCampanaAsync(
        string codigoLote,
        int anioCampana,
        CancellationToken cancellationToken = default);

    Task<LoteVino?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default);

    Task AddAsync(LoteVino lote, CancellationToken cancellationToken = default);
}
