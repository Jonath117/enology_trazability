using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.HarvestReception;

public sealed class LoteVinoConfiguration : IEntityTypeConfiguration<LoteVino>
{
    public void Configure(EntityTypeBuilder<LoteVino> builder)
    {
        builder.ToTable("lotes_vino");

        builder.HasKey(l => l.Id);
        builder.Property(l => l.Id).HasColumnName("id").ValueGeneratedNever();

        builder.Property(l => l.SyncStatus)
            .HasColumnName("sync_status")
            .HasMaxLength(20)
            .HasDefaultValue(SyncStatus.Synced)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseSyncStatus(v))
            .IsRequired();
        builder.Property(l => l.CreatedAtUtc).HasColumnName("created_at").IsRequired();
        builder.Property(l => l.UpdatedAtUtc).HasColumnName("updated_at").IsRequired();
        builder.Property(l => l.IsDeleted).HasColumnName("is_deleted").HasDefaultValue(false).IsRequired();

        builder.Property(l => l.ParametroFermentacionId).HasColumnName("parametro_fermentacion_id").IsRequired();
        builder.Property(l => l.RecipienteActualId).HasColumnName("recipiente_actual_id").IsRequired(false);
        builder.Property(l => l.CodigoLote).HasColumnName("codigo_lote").HasMaxLength(LoteVino.MaxCodigoLength).IsRequired();
        builder.Property(l => l.AnioCampana).HasColumnName("anio_campana").IsRequired();
        builder.Property(l => l.VariedadUva).HasColumnName("variedad_uva").HasMaxLength(80).IsRequired();
        builder.Property(l => l.EtapaActual)
            .HasColumnName("etapa_actual")
            .HasMaxLength(30)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseEtapaEnologica(v))
            .IsRequired();
        builder.Property(l => l.RendimientoMostoLitros).HasColumnName("rendimiento_mosto_litros").HasPrecision(10, 2).HasDefaultValue(0m).IsRequired();
        builder.Property(l => l.CorreccionAzucarGl).HasColumnName("correccion_azucar_gl").HasPrecision(6, 2).HasDefaultValue(0m).IsRequired();
        builder.Property(l => l.CorreccionAcidezGl).HasColumnName("correccion_acidez_gl").HasPrecision(6, 2).HasDefaultValue(0m).IsRequired();
        builder.Property(l => l.VolumenActualLitros).HasColumnName("volumen_actual_litros").HasPrecision(10, 2).IsRequired();
        builder.Property(l => l.FechaInicioUtc).HasColumnName("fecha_inicio").IsRequired();

        builder.HasIndex(l => new { l.CodigoLote, l.AnioCampana }).IsUnique().HasDatabaseName("uq_lotes_vino_codigo_campana");
        builder.HasIndex(l => l.UpdatedAtUtc).HasDatabaseName("ix_lotes_vino_updated_at");
        builder.HasQueryFilter(l => !l.IsDeleted);
    }
}
