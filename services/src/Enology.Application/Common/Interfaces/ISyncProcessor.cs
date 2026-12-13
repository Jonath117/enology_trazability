using Enology.Application.Features.Sync;

namespace Enology.Application.Common.Interfaces;

public interface ISyncProcessor
{
    Task<SyncPushResponseDto> PushAsync(
        SyncPushRequestDto request,
        Guid actorUserId,
        string actorRole,
        CancellationToken cancellationToken = default);

    Task<SyncPullResponseDto> PullAsync(
        DateTimeOffset? sinceUtc,
        CancellationToken cancellationToken = default);
}
