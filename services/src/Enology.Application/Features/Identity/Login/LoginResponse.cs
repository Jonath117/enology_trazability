namespace Enology.Application.Features.Identity.Login;

public sealed record LoginResponse(
    string AccessToken,
    DateTimeOffset ExpiresAtUtc,
    AuthenticatedUserDto User);

public sealed record AuthenticatedUserDto(
    Guid Id,
    string Correo,
    string Nombre,
    string Apellido,
    string NombreCompleto,
    string Rol,
    string Estado,
    bool RequiereCambioPassword);
