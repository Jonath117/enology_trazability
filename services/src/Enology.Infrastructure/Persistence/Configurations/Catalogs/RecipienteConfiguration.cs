using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.Catalogs;

public sealed class RecipienteConfiguration : IEntityTypeConfiguration<Recipiente>
{
    public void Configure(EntityTypeBuilder<Recipiente> builder)
    {
        builder.ToTable("recipientes");

        builder.HasKey(r => r.Id);

        builder.Property(r => r.Id)
            .HasColumnName("id")
            .ValueGeneratedNever();

        builder.Property(r => r.SyncStatus)
            .HasColumnName("sync_status")
            .HasMaxLength(20)
            .HasDefaultValue(SyncStatus.Synced)
            .HasConversion(
                v => v.ToDatabaseValue(),
                v => DomainEnumExtensions.ParseSyncStatus(v))
            .IsRequired();

        builder.Property(r => r.CreatedAtUtc)
            .HasColumnName("created_at")
            .IsRequired();

        builder.Property(r => r.UpdatedAtUtc)
            .HasColumnName("updated_at")
            .IsRequired();

        builder.Property(r => r.IsDeleted)
            .HasColumnName("is_deleted")
            .HasDefaultValue(false)
            .IsRequired();

        builder.Property(r => r.CodigoRecipiente)
            .HasColumnName("codigo_recipiente")
            .HasMaxLength(Recipiente.MaxCodigoLength)
            .IsRequired();

        builder.Property(r => r.Tipo)
            .HasColumnName("tipo")
            .HasMaxLength(30)
            .HasConversion(
                v => v.ToDatabaseValue(),
                v => DomainEnumExtensions.ParseTipoRecipiente(v))
            .IsRequired();

        builder.Property(r => r.MaterialRoble)
            .HasColumnName("material_roble")
            .HasMaxLength(30)
            .HasConversion(
                v => v.ToDatabaseValue(),
                v => DomainEnumExtensions.ParseMaterialRecipiente(v))
            .IsRequired();

        builder.Property(r => r.CantidadUnidades)
            .HasColumnName("cantidad_unidades")
            .HasDefaultValue(1)
            .IsRequired();

        builder.Property(r => r.CapacidadLitros)
            .HasColumnName("capacidad_litros")
            .HasPrecision(10, 2)
            .IsRequired();

        builder.Property(r => r.VolumenOcupadoLitros)
            .HasColumnName("volumen_ocupado_litros")
            .HasPrecision(10, 2)
            .HasDefaultValue(0m)
            .IsRequired();

        builder.Property(r => r.Estado)
            .HasColumnName("estado")
            .HasMaxLength(20)
            .HasDefaultValue(EstadoRecipiente.Disponible)
            .HasConversion(
                v => v.ToDatabaseValue(),
                v => DomainEnumExtensions.ParseEstadoRecipiente(v))
            .IsRequired();

        builder.HasIndex(r => r.CodigoRecipiente)
            .IsUnique()
            .HasDatabaseName("uq_recipientes_codigo");

        builder.HasIndex(r => r.UpdatedAtUtc)
            .HasDatabaseName("ix_recipientes_updated_at");

        builder.HasQueryFilter(r => !r.IsDeleted);
    }
}
