using System.Text.Json;

namespace Enology.Application.Features.Sync;

public sealed record SyncChangeItemDto(
    string OutboxId,
    string EntityName,
    Guid EntityId,
    string Operation,
    DateTimeOffset ClientUpdatedAtUtc,
    JsonElement Payload);

public sealed record SyncPushRequestDto(
    string DeviceId,
    IReadOnlyList<SyncChangeItemDto> Changes);

public sealed record SyncRejectedItemDto(
    string OutboxId,
    string EntityName,
    Guid EntityId,
    string Code,
    string Reason);

public sealed record SyncPushResponseDto(
    DateTimeOffset ServerTimestampUtc,
    IReadOnlyList<string> AcceptedOutboxIds,
    IReadOnlyList<SyncRejectedItemDto> Rejected);

public sealed record SyncPullResponseDto(
    DateTimeOffset ServerTimestampUtc,
    IReadOnlyDictionary<string, IReadOnlyList<JsonElement>> Entities);
