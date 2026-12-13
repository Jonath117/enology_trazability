using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.HarvestReception;

public sealed class RecepcionUvaConfiguration : IEntityTypeConfiguration<RecepcionUva>
{
    public void Configure(EntityTypeBuilder<RecepcionUva> builder)
    {
        builder.ToTable("recepciones_uva");

        builder.HasKey(r => r.Id);
        builder.Property(r => r.Id).HasColumnName("id").ValueGeneratedNever();

        builder.Property(r => r.SyncStatus)
            .HasColumnName("sync_status")
            .HasMaxLength(20)
            .HasDefaultValue(SyncStatus.Synced)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseSyncStatus(v))
            .IsRequired();
        builder.Property(r => r.CreatedAtUtc).HasColumnName("created_at").IsRequired();
        builder.Property(r => r.UpdatedAtUtc).HasColumnName("updated_at").IsRequired();
        builder.Property(r => r.IsDeleted).HasColumnName("is_deleted").HasDefaultValue(false).IsRequired();

        builder.Property(r => r.ProveedorParcelaId).HasColumnName("proveedor_parcela_id").IsRequired();
        builder.Property(r => r.MuestreoMadurezId).HasColumnName("muestreo_madurez_id").IsRequired(false);
        builder.Property(r => r.LoteVinoId).HasColumnName("lote_vino_id").IsRequired(false);
        builder.Property(r => r.UsuarioId).HasColumnName("usuario_id").IsRequired();
        builder.Property(r => r.FechaRecepcionUtc).HasColumnName("fecha_recepcion").IsRequired();
        builder.Property(r => r.VariedadUva).HasColumnName("variedad_uva").HasMaxLength(80).IsRequired();
        builder.Property(r => r.ModoPesaje)
            .HasColumnName("modo_pesaje")
            .HasMaxLength(30)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseModoPesajeBalanza(v))
            .IsRequired();
        builder.Property(r => r.TipoContenedor)
            .HasColumnName("tipo_contenedor")
            .HasMaxLength(30)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseTipoContenedorPesaje(v))
            .IsRequired();
        builder.Property(r => r.TaraReferenciaContenedorKg).HasColumnName("tara_referencia_contenedor_kg").HasPrecision(8, 3).HasDefaultValue(0m).IsRequired();
        builder.Property(r => r.CantidadUnidadesTotales).HasColumnName("cantidad_unidades_totales").HasDefaultValue(0).IsRequired();
        builder.Property(r => r.PesoBrutoTotalKg).HasColumnName("peso_bruto_total_kg").HasPrecision(10, 3).HasDefaultValue(0m).IsRequired();
        builder.Property(r => r.TaraTotalKg).HasColumnName("tara_total_kg").HasPrecision(10, 3).HasDefaultValue(0m).IsRequired();
        builder.Property(r => r.PesoNetoTotalKg).HasColumnName("peso_neto_total_kg").HasPrecision(10, 3).HasDefaultValue(0m).IsRequired();
        builder.Property(r => r.BrixIngreso).HasColumnName("brix_ingreso").HasPrecision(5, 2).IsRequired(false);
        builder.Property(r => r.PhIngreso).HasColumnName("ph_ingreso").HasPrecision(4, 2).IsRequired(false);
        builder.Property(r => r.AcidezIngresoGl).HasColumnName("acidez_ingreso_gl").HasPrecision(6, 2).IsRequired(false);
        builder.Property(r => r.EstadoSanitario).HasColumnName("estado_sanitario").HasMaxLength(120).IsRequired(false);
        builder.Property(r => r.Estado)
            .HasColumnName("estado")
            .HasMaxLength(20)
            .HasDefaultValue(EstadoRecepcion.EnPesaje)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseEstadoRecepcion(v))
            .IsRequired();

        builder.HasMany(r => r.Pesadas)
            .WithOne()
            .HasForeignKey(p => p.RecepcionUvaId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.Navigation(r => r.Pesadas).UsePropertyAccessMode(PropertyAccessMode.Field);

        builder.HasIndex(r => r.UpdatedAtUtc).HasDatabaseName("ix_recepciones_uva_updated_at");
        builder.HasQueryFilter(r => !r.IsDeleted);
    }
}
