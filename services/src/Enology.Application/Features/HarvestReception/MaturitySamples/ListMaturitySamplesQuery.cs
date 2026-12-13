using Enology.Application.Common.Interfaces;
using MediatR;

namespace Enology.Application.Features.HarvestReception.MaturitySamples;

public sealed record ListMaturitySamplesQuery(Guid? ParcelaId = null)
    : IRequest<IReadOnlyList<MaturitySampleDto>>;

public sealed class ListMaturitySamplesQueryHandler(IMuestreoMadurezRepository repository)
    : IRequestHandler<ListMaturitySamplesQuery, IReadOnlyList<MaturitySampleDto>>
{
    public async Task<IReadOnlyList<MaturitySampleDto>> Handle(
        ListMaturitySamplesQuery request,
        CancellationToken cancellationToken)
    {
        var items = await repository.ListAsync(request.ParcelaId, cancellationToken);
        return items.Select(MaturitySampleDto.FromEntity).ToList();
    }
}
