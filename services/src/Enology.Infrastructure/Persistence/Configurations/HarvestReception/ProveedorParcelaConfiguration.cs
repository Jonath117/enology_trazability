using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.HarvestReception;

public sealed class ProveedorParcelaConfiguration : IEntityTypeConfiguration<ProveedorParcela>
{
    public void Configure(EntityTypeBuilder<ProveedorParcela> builder)
    {
        builder.ToTable("proveedores_parcelas");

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

        builder.Property(p => p.NombreProveedor)
            .HasColumnName("nombre_proveedor")
            .HasMaxLength(ProveedorParcela.MaxProveedorLength)
            .IsRequired();
        builder.Property(p => p.CodigoParcela)
            .HasColumnName("codigo_parcela")
            .HasMaxLength(ProveedorParcela.MaxCodigoLength)
            .IsRequired();
        builder.Property(p => p.UbicacionVinedo)
            .HasColumnName("ubicacion_vinedo")
            .HasMaxLength(ProveedorParcela.MaxUbicacionLength)
            .IsRequired();
        builder.Property(p => p.VariedadPrincipal)
            .HasColumnName("variedad_principal")
            .HasMaxLength(ProveedorParcela.MaxVariedadLength)
            .IsRequired();

        builder.HasIndex(p => p.CodigoParcela).IsUnique().HasDatabaseName("uq_proveedores_parcelas_codigo");
        builder.HasIndex(p => p.UpdatedAtUtc).HasDatabaseName("ix_proveedores_parcelas_updated_at");
        builder.HasQueryFilter(p => !p.IsDeleted);
    }
}
