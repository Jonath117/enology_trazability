using Enology.Application.Common.Interfaces;
using MediatR;

namespace Enology.Application.Features.Sync;

public sealed record PullSyncChangesQuery(DateTimeOffset? SinceUtc)
    : IRequest<SyncPullResponseDto>;

public sealed class PullSyncChangesQueryHandler(ISyncProcessor syncProcessor)
    : IRequestHandler<PullSyncChangesQuery, SyncPullResponseDto>
{
    public Task<SyncPullResponseDto> Handle(
        PullSyncChangesQuery request,
        CancellationToken cancellationToken)
    {
        return syncProcessor.PullAsync(request.SinceUtc, cancellationToken);
    }
}
