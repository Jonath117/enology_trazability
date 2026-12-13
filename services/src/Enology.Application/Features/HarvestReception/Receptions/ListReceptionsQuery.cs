using Enology.Application.Common.Interfaces;
using MediatR;

namespace Enology.Application.Features.HarvestReception.Receptions;

public sealed record ListReceptionsQuery : IRequest<IReadOnlyList<ReceptionDto>>;

public sealed class ListReceptionsQueryHandler(IRecepcionUvaRepository repository)
    : IRequestHandler<ListReceptionsQuery, IReadOnlyList<ReceptionDto>>
{
    public async Task<IReadOnlyList<ReceptionDto>> Handle(
        ListReceptionsQuery request,
        CancellationToken cancellationToken)
    {
        var items = await repository.ListAsync(cancellationToken);
        return items.Select(ReceptionDto.FromEntity).ToList();
    }
}
