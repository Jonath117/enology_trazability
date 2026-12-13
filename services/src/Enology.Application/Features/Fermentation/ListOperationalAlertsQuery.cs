using Enology.Application.Common.Interfaces;
using MediatR;

namespace Enology.Application.Features.Fermentation;

public sealed record ListOperationalAlertsQuery(
    Guid? LoteVinoId = null,
    bool? SoloPendientes = null) : IRequest<IReadOnlyList<OperationalAlertDto>>;

public sealed class ListOperationalAlertsQueryHandler(IAlertaOperativaRepository repository)
    : IRequestHandler<ListOperationalAlertsQuery, IReadOnlyList<OperationalAlertDto>>
{
    public Task<IReadOnlyList<OperationalAlertDto>> Handle(
        ListOperationalAlertsQuery request,
        CancellationToken cancellationToken)
    {
        return repository.ListAsync(request.LoteVinoId, request.SoloPendientes, cancellationToken);
    }
}
