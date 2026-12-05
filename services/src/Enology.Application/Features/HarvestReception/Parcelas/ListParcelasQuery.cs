using Enology.Application.Common.Interfaces;
using MediatR;

namespace Enology.Application.Features.HarvestReception.Parcelas;

public sealed record ListParcelasQuery : IRequest<IReadOnlyList<ParcelaDto>>;

public sealed class ListParcelasQueryHandler(IProveedorParcelaRepository repository)
    : IRequestHandler<ListParcelasQuery, IReadOnlyList<ParcelaDto>>
{
    public async Task<IReadOnlyList<ParcelaDto>> Handle(
        ListParcelasQuery request,
        CancellationToken cancellationToken)
    {
        var items = await repository.ListAsync(cancellationToken);
        return items.Select(ParcelaDto.FromEntity).ToList();
    }
}
