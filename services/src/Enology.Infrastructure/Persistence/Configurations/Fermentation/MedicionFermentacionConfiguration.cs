using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.Fermentation;

public sealed class MedicionFermentacionConfiguration : IEntityTypeConfiguration<MedicionFermentacion>
{
    public void Configure(EntityTypeBuilder<MedicionFermentacion> builder)
    {
        builder.ToTable("mediciones_fermentacion");

        builder.HasKey(m => m.Id);
        builder.Property(m => m.Id).HasColumnName("id").ValueGeneratedNever();

        builder.Property(m => m.SyncStatus)
            .HasColumnName("sync_status")
            .HasMaxLength(20)
            .HasDefaultValue(SyncStatus.Synced)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseSyncStatus(v))
            .IsRequired();
        builder.Property(m => m.CreatedAtUtc).HasColumnName("created_at").IsRequired();
        builder.Property(m => m.UpdatedAtUtc).HasColumnName("updated_at").IsRequired();
        builder.Property(m => m.IsDeleted).HasColumnName("is_deleted").HasDefaultValue(false).IsRequired();

        builder.Property(m => m.LoteVinoId).HasColumnName("lote_vino_id").IsRequired();
        builder.Property(m => m.UsuarioId).HasColumnName("usuario_id").IsRequired();
        builder.Property(m => m.FechaMedicionUtc).HasColumnName("fecha_medicion").IsRequired();
        builder.Property(m => m.TemperaturaC).HasColumnName("temperatura_c").HasPrecision(5, 2).IsRequired();
        builder.Property(m => m.DensidadGl).HasColumnName("densidad_gl").HasPrecision(6, 2).IsRequired();
        builder.Property(m => m.FrioActivado).HasColumnName("frio_activado").HasDefaultValue(false).IsRequired();
        builder.Property(m => m.PhLaboratorio).HasColumnName("ph_laboratorio").HasPrecision(4, 2).IsRequired(false);
        builder.Property(m => m.AcidezTotalGl).HasColumnName("acidez_total_gl").HasPrecision(6, 2).IsRequired(false);
        builder.Property(m => m.AcidezVolatilGl).HasColumnName("acidez_volatil_gl").HasPrecision(6, 2).IsRequired(false);
        builder.Property(m => m.AzucarResidualGl).HasColumnName("azucar_residual_gl").HasPrecision(6, 2).IsRequired(false);
        builder.Property(m => m.Observaciones).HasColumnName("observaciones").IsRequired(false);

        builder.HasIndex(m => new { m.LoteVinoId, m.FechaMedicionUtc }).HasDatabaseName("ix_mediciones_lote_fecha");
        builder.HasIndex(m => m.UpdatedAtUtc).HasDatabaseName("ix_med_ferm_updated_at");
        builder.HasQueryFilter(m => !m.IsDeleted);
    }
}
