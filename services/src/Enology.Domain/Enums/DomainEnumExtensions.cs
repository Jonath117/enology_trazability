using Enology.Domain.Common;

namespace Enology.Domain.Enums;

public static class DomainEnumExtensions
{
    public static string ToDatabaseValue(this SyncStatus status) => status switch
    {
        SyncStatus.Pending => "PENDING",
        SyncStatus.Synced => "SYNCED",
        _ => throw new DomainException("ENUM_SYNC_STATUS_INVALIDO", $"Estado de sincronización no reconocido: {status}.")
    };

    public static SyncStatus ParseSyncStatus(string value) => value switch
    {
        "PENDING" => SyncStatus.Pending,
        "SYNCED" => SyncStatus.Synced,
        _ => throw new DomainException("ENUM_SYNC_STATUS_INVALIDO", $"Valor de estado de sincronización inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this RolUsuario rol) => rol switch
    {
        RolUsuario.Operario => "OPERARIO",
        RolUsuario.EnologoJefe => "ENOLOGO_JEFE",
        _ => throw new DomainException("USUARIO_ROL_INVALIDO", $"Rol de usuario no reconocido: {rol}.")
    };

    public static RolUsuario ParseRolUsuario(string value) => value switch
    {
        "OPERARIO" => RolUsuario.Operario,
        "ENOLOGO_JEFE" => RolUsuario.EnologoJefe,
        _ => throw new DomainException("USUARIO_ROL_INVALIDO", $"Valor de rol de usuario inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this EstadoUsuario estado) => estado switch
    {
        EstadoUsuario.Activo => "ACTIVO",
        EstadoUsuario.Inactivo => "INACTIVO",
        EstadoUsuario.Bloqueado => "BLOQUEADO",
        _ => throw new DomainException("USUARIO_ESTADO_INVALIDO", $"Estado de usuario no reconocido: {estado}.")
    };

    public static EstadoUsuario ParseEstadoUsuario(string value) => value switch
    {
        "ACTIVO" => EstadoUsuario.Activo,
        "INACTIVO" => EstadoUsuario.Inactivo,
        "BLOQUEADO" => EstadoUsuario.Bloqueado,
        _ => throw new DomainException("USUARIO_ESTADO_INVALIDO", $"Valor de estado de usuario inválido: '{value}'.")
    };
}
