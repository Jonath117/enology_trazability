using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.Catalogs;

public sealed class ParametroFermentacionConfiguration : IEntityTypeConfiguration<ParametroFermentacion>
{
    public void Configure(EntityTypeBuilder<ParametroFermentacion> builder)
    {
        builder.ToTable("parametros_fermentacion");

        builder.HasKey(p => p.Id);

        builder.Property(p => p.Id)
            .HasColumnName("id")
            .ValueGeneratedNever();

        builder.Property(p => p.SyncStatus)
            .HasColumnName("sync_status")
            .HasMaxLength(20)
            .HasDefaultValue(SyncStatus.Synced)
            .HasConversion(
                v => v.ToDatabaseValue(),
                v => DomainEnumExtensions.ParseSyncStatus(v))
            .IsRequired();

        builder.Property(p => p.CreatedAtUtc)
            .HasColumnName("created_at")
            .IsRequired();

        builder.Property(p => p.UpdatedAtUtc)
            .HasColumnName("updated_at")
            .IsRequired();

        builder.Property(p => p.IsDeleted)
            .HasColumnName("is_deleted")
            .HasDefaultValue(false)
            .IsRequired();

        builder.Property(p => p.NombrePerfil)
            .HasColumnName("nombre_perfil")
            .HasMaxLength(ParametroFermentacion.MaxNombrePerfilLength)
            .IsRequired();

        builder.Property(p => p.EstiloVino)
            .HasColumnName("estilo_vino")
            .HasMaxLength(30)
            .HasConversion(
                v => v.ToDatabaseValue(),
                v => DomainEnumExtensions.ParseEstiloVino(v))
            .IsRequired();

        builder.Property(p => p.TempMinC)
            .HasColumnName("temp_min_c")
            .HasPrecision(5, 2)
            .IsRequired();

        builder.Property(p => p.TempMaxC)
            .HasColumnName("temp_max_c")
            .HasPrecision(5, 2)
            .IsRequired();

        builder.Property(p => p.DeltaDensidadMinDiaria)
            .HasColumnName("delta_densidad_min_diaria")
            .HasPrecision(6, 2)
            .IsRequired();

        builder.Property(p => p.FrecuenciaMedicionHoras)
            .HasColumnName("frecuencia_medicion_horas")
            .IsRequired();

        builder.HasIndex(p => p.NombrePerfil)
            .IsUnique()
            .HasDatabaseName("uq_param_ferm_nombre_perfil");

        builder.HasIndex(p => p.UpdatedAtUtc)
            .HasDatabaseName("ix_param_ferm_updated_at");

        builder.HasQueryFilter(p => !p.IsDeleted);
    }
}
