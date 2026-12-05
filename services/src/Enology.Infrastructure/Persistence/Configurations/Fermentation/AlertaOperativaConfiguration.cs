using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.Fermentation;

public sealed class AlertaOperativaConfiguration : IEntityTypeConfiguration<AlertaOperativa>
{
    public void Configure(EntityTypeBuilder<AlertaOperativa> builder)
    {
        builder.ToTable("alertas_operativas");

        builder.HasKey(a => a.Id);
        builder.Property(a => a.Id).HasColumnName("id").ValueGeneratedNever();

        builder.Property(a => a.SyncStatus)
            .HasColumnName("sync_status")
            .HasMaxLength(20)
            .HasDefaultValue(SyncStatus.Synced)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseSyncStatus(v))
            .IsRequired();
        builder.Property(a => a.CreatedAtUtc).HasColumnName("created_at").IsRequired();
        builder.Property(a => a.UpdatedAtUtc).HasColumnName("updated_at").IsRequired();
        builder.Property(a => a.IsDeleted).HasColumnName("is_deleted").HasDefaultValue(false).IsRequired();

        builder.Property(a => a.MedicionFermentacionId).HasColumnName("medicion_fermentacion_id").IsRequired(false);
        builder.Property(a => a.LoteInsumoId).HasColumnName("lote_insumo_id").IsRequired(false);
        builder.Property(a => a.TipoAlerta)
            .HasColumnName("tipo_alerta")
            .HasMaxLength(35)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseTipoAlerta(v))
            .IsRequired();
        builder.Property(a => a.Severidad)
            .HasColumnName("severidad")
            .HasMaxLength(20)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseSeveridadAlerta(v))
            .IsRequired();
        builder.Property(a => a.Mensaje).HasColumnName("mensaje").IsRequired();
        builder.Property(a => a.AccionSugerida).HasColumnName("accion_sugerida").IsRequired();
        builder.Property(a => a.FechaGeneracionUtc).HasColumnName("fecha_generacion").IsRequired();
        builder.Property(a => a.Atendida).HasColumnName("atendida").HasDefaultValue(false).IsRequired();

        builder.HasIndex(a => a.UpdatedAtUtc).HasDatabaseName("ix_alertas_updated_at");
        builder.HasQueryFilter(a => !a.IsDeleted);
    }
}
