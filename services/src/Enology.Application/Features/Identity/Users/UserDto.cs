using Enology.Domain.Entities;
using Enology.Domain.Enums;

namespace Enology.Application.Features.Identity.Users;

public sealed record UserDto(
    Guid Id,
    string Nombre,
    string Apellido,
    string NombreCompleto,
    string Correo,
    string Rol,
    string Estado,
    bool RequiereCambioPassword,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc)
{
    public static UserDto FromEntity(Usuario usuario) => new(
        usuario.Id,
        usuario.Nombre,
        usuario.Apellido,
        usuario.NombreCompleto,
        usuario.Correo,
        usuario.Rol.ToDatabaseValue(),
        usuario.Estado.ToDatabaseValue(),
        usuario.RequiereCambioPassword,
        usuario.CreatedAtUtc,
        usuario.UpdatedAtUtc);
}
