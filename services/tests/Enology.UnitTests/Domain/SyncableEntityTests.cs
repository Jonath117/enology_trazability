using Enology.Domain.Common;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Domain;

public sealed class SyncableEntityTests
{
    private sealed class DummySyncableEntity(Guid? id = null, DateTimeOffset? nowUtc = null)
        : SyncableEntity(id, nowUtc);

    [Fact]
    public void Constructor_DebeGenerarUuidYMetadatosUtcCuandoNoSeProveeId()
    {
        var fixedNow = new DateTimeOffset(2026, 11, 22, 12, 0, 0, TimeSpan.Zero);

        var entity = new DummySyncableEntity(nowUtc: fixedNow);

        entity.Id.Should().NotBe(Guid.Empty);
        entity.SyncStatus.Should().Be(SyncStatus.Synced);
        entity.CreatedAtUtc.Should().Be(fixedNow);
        entity.UpdatedAtUtc.Should().Be(fixedNow);
        entity.IsDeleted.Should().BeFalse();
    }

    [Fact]
    public void SoftDelete_DebeMarcarEliminacionLogicaYActualizarTimestamp()
    {
        var created = new DateTimeOffset(2026, 11, 22, 12, 0, 0, TimeSpan.Zero);
        var deleted = created.AddMinutes(10);
        var entity = new DummySyncableEntity(nowUtc: created);

        entity.SoftDelete(deleted);

        entity.IsDeleted.Should().BeTrue();
        entity.UpdatedAtUtc.Should().Be(deleted);
        entity.CreatedAtUtc.Should().Be(created);
    }
}
