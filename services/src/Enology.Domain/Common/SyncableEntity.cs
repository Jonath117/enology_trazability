using Enology.Domain.Enums;

namespace Enology.Domain.Common;

/// <summary>
/// Clase base abstracta (EntidadSincronizable) heredada por las 15 entidades de negocio.
/// Garantiza identidad universal UUID v4, trazabilidad temporal UTC, estado de sincronización y borrado lógico.
/// </summary>
public abstract class SyncableEntity
{
    public Guid Id { get; protected set; }
    public SyncStatus SyncStatus { get; protected set; }
    public DateTimeOffset CreatedAtUtc { get; protected set; }
    public DateTimeOffset UpdatedAtUtc { get; protected set; }
    public bool IsDeleted { get; protected set; }

    protected SyncableEntity()
    {
    }

    protected SyncableEntity(Guid? id = null, DateTimeOffset? nowUtc = null)
    {
        var timestamp = nowUtc ?? DateTimeOffset.UtcNow;
        Id = id.HasValue && id.Value != Guid.Empty ? id.Value : Guid.NewGuid();
        SyncStatus = SyncStatus.Synced;
        CreatedAtUtc = timestamp;
        UpdatedAtUtc = timestamp;
        IsDeleted = false;
    }

    public void Touch(DateTimeOffset? nowUtc = null)
    {
        UpdatedAtUtc = nowUtc ?? DateTimeOffset.UtcNow;
    }

    public void MarkAsSynced(DateTimeOffset? serverTimeUtc = null)
    {
        SyncStatus = SyncStatus.Synced;
        UpdatedAtUtc = serverTimeUtc ?? DateTimeOffset.UtcNow;
    }

    public void SoftDelete(DateTimeOffset? nowUtc = null)
    {
        IsDeleted = true;
        Touch(nowUtc);
    }
}
