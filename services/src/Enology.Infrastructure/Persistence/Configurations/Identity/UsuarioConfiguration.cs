using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Enology.Infrastructure.Persistence.Configurations.Identity;

public sealed class UsuarioConfiguration : IEntityTypeConfiguration<Usuario>
{
    public void Configure(EntityTypeBuilder<Usuario> builder)
    {
        builder.ToTable("usuarios");

        builder.HasKey(u => u.Id);

        builder.Property(u => u.Id)
            .HasColumnName("id")
            .ValueGeneratedNever();

        builder.Property(u => u.SyncStatus)
            .HasColumnName("sync_status")
            .HasMaxLength(20)
            .HasDefaultValue(SyncStatus.Synced)
            .HasConversion(
                v => v.ToDatabaseValue(),
                v => DomainEnumExtensions.ParseSyncStatus(v))
            .IsRequired();

        builder.Property(u => u.CreatedAtUtc)
            .HasColumnName("created_at")
            .IsRequired();

        builder.Property(u => u.UpdatedAtUtc)
            .HasColumnName("updated_at")
            .IsRequired();

        builder.Property(u => u.IsDeleted)
            .HasColumnName("is_deleted")
            .HasDefaultValue(false)
            .IsRequired();

        builder.Property(u => u.Nombre)
            .HasColumnName("nombre")
            .HasMaxLength(Usuario.MaxNombreLength)
            .IsRequired();

        builder.Property(u => u.Apellido)
            .HasColumnName("apellido")
            .HasMaxLength(Usuario.MaxApellidoLength)
            .IsRequired();

        builder.Property(u => u.Correo)
            .HasColumnName("correo")
            .HasMaxLength(Usuario.MaxCorreoLength)
            .IsRequired();

        builder.Property(u => u.PasswordHash)
            .HasColumnName("password_hash")
            .HasMaxLength(Usuario.MaxPasswordHashLength)
            .IsRequired();

        builder.Property(u => u.Rol)
            .HasColumnName("rol")
            .HasMaxLength(30)
            .HasConversion(
                v => v.ToDatabaseValue(),
                v => DomainEnumExtensions.ParseRolUsuario(v))
            .IsRequired();

        builder.Property(u => u.Estado)
            .HasColumnName("estado")
            .HasMaxLength(20)
            .HasDefaultValue(EstadoUsuario.Activo)
            .HasConversion(
                v => v.ToDatabaseValue(),
                v => DomainEnumExtensions.ParseEstadoUsuario(v))
            .IsRequired();

        builder.Property(u => u.RequiereCambioPassword)
            .HasColumnName("requiere_cambio_password")
            .HasDefaultValue(true)
            .IsRequired();

        builder.Property(u => u.PasswordUpdatedAtUtc)
            .HasColumnName("password_updated_at")
            .IsRequired(false);

        builder.Ignore(u => u.NombreCompleto);
        builder.Ignore(u => u.PuedeAutenticarse);

        builder.HasIndex(u => u.Correo)
            .IsUnique()
            .HasDatabaseName("uq_usuarios_correo");

        builder.HasIndex(u => u.UpdatedAtUtc)
            .HasDatabaseName("ix_usuarios_updated_at");

        builder.HasQueryFilter(u => !u.IsDeleted);
    }
}
