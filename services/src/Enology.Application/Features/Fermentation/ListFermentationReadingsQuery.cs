using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using MediatR;

namespace Enology.Application.Features.Fermentation;

public sealed record ListFermentationReadingsQuery(Guid LoteVinoId)
    : IRequest<IReadOnlyList<FermentationReadingDto>>;

public sealed class ListFermentationReadingsQueryHandler(
    ILoteVinoRepository loteRepository,
    IMedicionFermentacionRepository medicionRepository)
    : IRequestHandler<ListFermentationReadingsQuery, IReadOnlyList<FermentationReadingDto>>
{
    public async Task<IReadOnlyList<FermentationReadingDto>> Handle(
        ListFermentationReadingsQuery request,
        CancellationToken cancellationToken)
    {
        _ = await loteRepository.GetByIdAsync(request.LoteVinoId, cancellationToken)
            ?? throw new NotFoundException(
                "LOTE_NO_ENCONTRADO",
                $"No se encontró el lote de vino '{request.LoteVinoId}'.");

        var items = await medicionRepository.ListByLoteAsync(request.LoteVinoId, cancellationToken);
        return items.Select(FermentationReadingDto.FromEntity).ToList();
    }
}
