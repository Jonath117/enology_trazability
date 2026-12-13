using Enology.Application.Common.Interfaces;
using MediatR;

namespace Enology.Application.Features.Catalogs.Vessels;

public sealed record ListVesselsQuery : IRequest<IReadOnlyList<VesselDto>>;

public sealed class ListVesselsQueryHandler(IRecipienteRepository repository)
    : IRequestHandler<ListVesselsQuery, IReadOnlyList<VesselDto>>
{
    public async Task<IReadOnlyList<VesselDto>> Handle(
        ListVesselsQuery request,
        CancellationToken cancellationToken)
    {
        var items = await repository.ListAsync(cancellationToken);
        return items.Select(VesselDto.FromEntity).ToList();
    }
}
