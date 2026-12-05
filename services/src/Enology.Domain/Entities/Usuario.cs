using System.Net.Mail;
using Enology.Domain.Common;
using Enology.Domain.Enums;

namespace Enology.Domain.Entities;

/// <summary>
/// Representa un usuario operativo o enólogo jefe del sistema (tabla <c>usuarios</c>).
/// </summary>
public sealed class Usuario : SyncableEntity
{
    public const int MaxNombreLength = 100;
    public const int MaxApellidoLength = 100;
    public const int MaxCorreoLength = 180;
    public const int MaxPasswordHashLength = 255;

    public string Nombre { get; private set; } = string.Empty;
    public string Apellido { get; private set; } = string.Empty;
    public string Correo { get; private set; } = string.Empty;
    public string PasswordHash { get; private set; } = string.Empty;
    public RolUsuario Rol { get; private set; }
    public EstadoUsuario Estado { get; private set; }
    public bool RequiereCambioPassword { get; private set; }
    public DateTimeOffset? PasswordUpdatedAtUtc { get; private set; }

    public string NombreCompleto => $"{Nombre} {Apellido}";
    public bool PuedeAutenticarse => !IsDeleted && Estado == EstadoUsuario.Activo;

    private Usuario()
    {
    }

    private Usuario(
        Guid? id,
        DateTimeOffset? nowUtc,
        string nombre,
        string apellido,
        string correo,
        string passwordHash,
        RolUsuario rol,
        bool requiereCambioPassword)
        : base(id, nowUtc)
    {
        Nombre = nombre;
        Apellido = apellido;
        Correo = correo;
        PasswordHash = passwordHash;
        Rol = rol;
        Estado = EstadoUsuario.Activo;
        RequiereCambioPassword = requiereCambioPassword;
        PasswordUpdatedAtUtc = null;
    }

    public static Usuario Crear(
        string nombre,
        string apellido,
        string correo,
        string passwordHash,
        RolUsuario rol,
        bool requiereCambioPassword = true,
        Guid? id = null,
        DateTimeOffset? nowUtc = null)
    {
        var nombreNormalizado = ValidarNombre(nombre, "USUARIO_NOMBRE_INVALIDO", "El nombre", MaxNombreLength);
        var apellidoNormalizado = ValidarNombre(apellido, "USUARIO_APELLIDO_INVALIDO", "El apellido", MaxApellidoLength);
        var correoNormalizado = NormalizarYValidarCorreo(correo);
        var hashValidado = ValidarPasswordHash(passwordHash);

        if (!Enum.IsDefined(rol))
        {
            throw new DomainException("USUARIO_ROL_INVALIDO", $"El rol '{rol}' no es válido.");
        }

        return new Usuario(
            id,
            nowUtc,
            nombreNormalizado,
            apellidoNormalizado,
            correoNormalizado,
            hashValidado,
            rol,
            requiereCambioPassword);
    }

    public void CambiarEstado(EstadoUsuario nuevoEstado, DateTimeOffset? nowUtc = null)
    {
        if (!Enum.IsDefined(nuevoEstado))
        {
            throw new DomainException("USUARIO_ESTADO_INVALIDO", $"El estado '{nuevoEstado}' no es válido.");
        }

        Estado = nuevoEstado;
        Touch(nowUtc);
    }

    public void CambiarRol(RolUsuario nuevoRol, DateTimeOffset? nowUtc = null)
    {
        if (!Enum.IsDefined(nuevoRol))
        {
            throw new DomainException("USUARIO_ROL_INVALIDO", $"El rol '{nuevoRol}' no es válido.");
        }

        Rol = nuevoRol;
        Touch(nowUtc);
    }

    public void ActualizarPasswordHash(
        string nuevoPasswordHash,
        bool requiereCambioPassword = false,
        DateTimeOffset? nowUtc = null)
    {
        var hashValidado = ValidarPasswordHash(nuevoPasswordHash);
        var timestamp = nowUtc ?? DateTimeOffset.UtcNow;

        PasswordHash = hashValidado;
        RequiereCambioPassword = requiereCambioPassword;
        PasswordUpdatedAtUtc = timestamp;
        Touch(timestamp);
    }

    private static string ValidarNombre(string? valor, string errorCode, string campo, int maxLength)
    {
        if (string.IsNullOrWhiteSpace(valor))
        {
            throw new DomainException(errorCode, $"{campo} es obligatorio.");
        }

        var trimmed = valor.Trim();
        if (trimmed.Length > maxLength)
        {
            throw new DomainException(errorCode, $"{campo} no puede exceder {maxLength} caracteres.");
        }

        return trimmed;
    }

    private static string NormalizarYValidarCorreo(string? correo)
    {
        if (string.IsNullOrWhiteSpace(correo))
        {
            throw new DomainException("USUARIO_CORREO_INVALIDO", "El correo electrónico es obligatorio.");
        }

        var normalized = correo.Trim().ToLowerInvariant();
        if (normalized.Length > MaxCorreoLength || normalized.Any(char.IsWhiteSpace))
        {
            throw new DomainException("USUARIO_CORREO_INVALIDO", "El correo electrónico tiene un formato inválido o excede 180 caracteres.");
        }

        if (!MailAddress.TryCreate(normalized, out var mailAddress) ||
            !string.Equals(mailAddress.Address, normalized, StringComparison.Ordinal) ||
            !mailAddress.Host.Contains('.', StringComparison.Ordinal) ||
            mailAddress.Host.StartsWith('.') ||
            mailAddress.Host.EndsWith('.'))
        {
            throw new DomainException("USUARIO_CORREO_INVALIDO", "El correo electrónico no tiene un formato válido.");
        }

        return normalized;
    }

    private static string ValidarPasswordHash(string? passwordHash)
    {
        if (string.IsNullOrWhiteSpace(passwordHash))
        {
            throw new DomainException("USUARIO_PASSWORD_HASH_INVALIDO", "El hash de contraseña es obligatorio.");
        }

        var trimmed = passwordHash.Trim();
        if (trimmed.Length > MaxPasswordHashLength)
        {
            throw new DomainException("USUARIO_PASSWORD_HASH_INVALIDO", $"El hash de contraseña no puede exceder {MaxPasswordHashLength} caracteres.");
        }

        return trimmed;
    }
}
