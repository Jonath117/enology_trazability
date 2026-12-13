using Enology.Application.Common.Interfaces;
using MediatR;

namespace Enology.Application.Features.Catalogs.FermentationProfiles;

public sealed record ListFermentationProfilesQuery : IRequest<IReadOnlyList<FermentationProfileDto>>;

public sealed class ListFermentationProfilesQueryHandler(
    IParametroFermentacionRepository repository)
    : IRequestHandler<ListFermentationProfilesQuery, IReadOnlyList<FermentationProfileDto>>
{
    public async Task<IReadOnlyList<FermentationProfileDto>> Handle(
        ListFermentationProfilesQuery request,
        CancellationToken cancellationToken)
    {
        var items = await repository.ListAsync(cancellationToken);
        return items.Select(FermentationProfileDto.FromEntity).ToList();
    }
}
