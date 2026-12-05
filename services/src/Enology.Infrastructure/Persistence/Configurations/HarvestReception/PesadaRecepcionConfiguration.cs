using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.HarvestReception;

public sealed class PesadaRecepcionConfiguration : IEntityTypeConfiguration<PesadaRecepcion>
{
    public void Configure(EntityTypeBuilder<PesadaRecepcion> builder)
    {
        builder.ToTable("pesadas_recepcion");

        builder.HasKey(p => p.Id);
        builder.Property(p => p.Id).HasColumnName("id").ValueGeneratedNever();

        builder.Property(p => p.SyncStatus)
            .HasColumnName("sync_status")
            .HasMaxLength(20)
            .HasDefaultValue(SyncStatus.Synced)
            .HasConversion(v => v.ToDatabaseValue(), v => DomainEnumExtensions.ParseSyncStatus(v))
            .IsRequired();
        builder.Property(p => p.CreatedAtUtc).HasColumnName("created_at").IsRequired();
        builder.Property(p => p.UpdatedAtUtc).HasColumnName("updated_at").IsRequired();
        builder.Property(p => p.IsDeleted).HasColumnName("is_deleted").HasDefaultValue(false).IsRequired();

        builder.Property(p => p.RecepcionUvaId).HasColumnName("recepcion_uva_id").IsRequired();
        builder.Property(p => p.NumeroPesada).HasColumnName("numero_pesada").IsRequired();
        builder.Property(p => p.UnidadesEnPesada).HasColumnName("unidades_en_pesada").IsRequired();
        builder.Property(p => p.PesoBrutoKg).HasColumnName("peso_bruto_kg").HasPrecision(10, 3).IsRequired();
        builder.Property(p => p.TaraAplicadaKg).HasColumnName("tara_aplicada_kg").HasPrecision(10, 3).HasDefaultValue(0m).IsRequired();
        builder.Property(p => p.PesoNetoKg).HasColumnName("peso_neto_kg").HasPrecision(10, 3).IsRequired();
        builder.Property(p => p.FechaPesadaUtc).HasColumnName("fecha_pesada").IsRequired();

        builder.HasIndex(p => new { p.RecepcionUvaId, p.NumeroPesada }).IsUnique().HasDatabaseName("uq_pesadas_recepcion_numero");
        builder.HasIndex(p => p.UpdatedAtUtc).HasDatabaseName("ix_pesadas_recepcion_updated_at");
        builder.HasQueryFilter(p => !p.IsDeleted);
    }
}
