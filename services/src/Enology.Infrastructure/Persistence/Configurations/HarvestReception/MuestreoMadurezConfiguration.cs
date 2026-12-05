using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.HarvestReception;

public sealed class MuestreoMadurezConfiguration : IEntityTypeConfiguration<MuestreoMadurez>
{
    public void Configure(EntityTypeBuilder<MuestreoMadurez> builder)
    {
        builder.ToTable("muestreos_madurez");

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

        builder.Property(m => m.ProveedorParcelaId).HasColumnName("proveedor_parcela_id").IsRequired();
        builder.Property(m => m.UsuarioId).HasColumnName("usuario_id").IsRequired();
        builder.Property(m => m.FechaMuestreoUtc).HasColumnName("fecha_muestreo").IsRequired();
        builder.Property(m => m.VariedadUva).HasColumnName("variedad_uva").HasMaxLength(80).IsRequired();
        builder.Property(m => m.GradosBrix).HasColumnName("grados_brix").HasPrecision(5, 2).IsRequired();
        builder.Property(m => m.Ph).HasColumnName("ph").HasPrecision(4, 2).IsRequired();
        builder.Property(m => m.AcidezTotalGl).HasColumnName("acidez_total_gl").HasPrecision(6, 2).IsRequired();
        builder.Property(m => m.EstadoSanitario).HasColumnName("estado_sanitario").HasMaxLength(120).IsRequired();
        builder.Property(m => m.AutorizadoCosecha).HasColumnName("autorizado_cosecha").HasDefaultValue(false).IsRequired();
        builder.Property(m => m.Observaciones).HasColumnName("observaciones").IsRequired(false);

        builder.HasIndex(m => new { m.ProveedorParcelaId, m.FechaMuestreoUtc }).HasDatabaseName("ix_muestreos_parcela_fecha");
        builder.HasIndex(m => m.UpdatedAtUtc).HasDatabaseName("ix_muestreos_madurez_updated_at");
        builder.HasQueryFilter(m => !m.IsDeleted);
    }
}
