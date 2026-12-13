using System.Text.Json;
using Enology.Application.Common.Interfaces;
using Enology.Application.Features.Sync;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Application;

public sealed class SyncHandlersTests
{
    [Fact]
    public async Task PushSyncBatch_DebeDelegarActorYCambiosAlProcesador()
    {
        var stub = new StubSyncProcessor();
        var handler = new PushSyncBatchCommandHandler(stub);
        var actorId = Guid.NewGuid();
        var itemId = Guid.NewGuid();
        var payload = JsonDocument.Parse("{\"id\":\"1\"}").RootElement;

        var result = await handler.Handle(
            new PushSyncBatchCommand(
                "android-device-1",
                [new SyncChangeItemDto("outbox-1", "mediciones_fermentacion", itemId, "CREATE", DateTimeOffset.UtcNow, payload)],
                actorId,
                "OPERARIO"),
            CancellationToken.None);

        stub.CapturedActorId.Should().Be(actorId);
        stub.CapturedActorRole.Should().Be("OPERARIO");
        stub.CapturedRequest?.DeviceId.Should().Be("android-device-1");
        result.AcceptedOutboxIds.Should().ContainSingle().Which.Should().Be("outbox-1");
    }

    [Fact]
    public async Task PullSyncChanges_DebePropagarSinceUtcAlProcesador()
    {
        var stub = new StubSyncProcessor();
        var handler = new PullSyncChangesQueryHandler(stub);
        var since = new DateTimeOffset(2026, 12, 4, 12, 0, 0, TimeSpan.Zero);

        var result = await handler.Handle(new PullSyncChangesQuery(since), CancellationToken.None);

        stub.CapturedSinceUtc.Should().Be(since);
        result.Entities.Should().ContainKey("lotes_vino");
    }

    [Fact]
    public void PushValidator_DebeRechazarOperacionInvalidaYDeviceVacio()
    {
        var validator = new PushSyncBatchCommandValidator();
        var payload = JsonDocument.Parse("{}").RootElement;

        var res = validator.Validate(
            new PushSyncBatchCommand(
                "",
                [new SyncChangeItemDto("out-1", "recipientes", Guid.NewGuid(), "INVALID", DateTimeOffset.UtcNow, payload)],
                Guid.NewGuid(),
                "OPERARIO"));

        res.IsValid.Should().BeFalse();
        res.Errors.Should().HaveCountGreaterThanOrEqualTo(2);
    }

    private sealed class StubSyncProcessor : ISyncProcessor
    {
        public SyncPushRequestDto? CapturedRequest { get; private set; }
        public Guid CapturedActorId { get; private set; }
        public string? CapturedActorRole { get; private set; }
        public DateTimeOffset? CapturedSinceUtc { get; private set; }

        public Task<SyncPushResponseDto> PushAsync(
            SyncPushRequestDto request,
            Guid actorUserId,
            string actorRole,
            CancellationToken cancellationToken = default)
        {
            CapturedRequest = request;
            CapturedActorId = actorUserId;
            CapturedActorRole = actorRole;

            return Task.FromResult(new SyncPushResponseDto(
                DateTimeOffset.UtcNow,
                request.Changes.Select(c => c.OutboxId).ToList(),
                []));
        }

        public Task<SyncPullResponseDto> PullAsync(
            DateTimeOffset? sinceUtc,
            CancellationToken cancellationToken = default)
        {
            CapturedSinceUtc = sinceUtc;
            IReadOnlyDictionary<string, IReadOnlyList<JsonElement>> data =
                new Dictionary<string, IReadOnlyList<JsonElement>>
                {
                    ["lotes_vino"] = []
                };

            return Task.FromResult(new SyncPullResponseDto(DateTimeOffset.UtcNow, data));
        }
    }
}
