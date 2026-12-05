using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Enums;
using MediatR;

namespace Enology.Application.Features.Identity.Login;

public sealed class LoginCommandHandler(
    IUsuarioRepository usuarioRepository,
    IPasswordHasher passwordHasher,
    IJwtTokenGenerator jwtTokenGenerator)
    : IRequestHandler<LoginCommand, LoginResponse>
{
    public async Task<LoginResponse> Handle(LoginCommand request, CancellationToken cancellationToken)
    {
        var correoNormalizado = request.Correo.Trim().ToLowerInvariant();
        var usuario = await usuarioRepository.GetByCorreoAsync(correoNormalizado, cancellationToken);

        if (usuario is null ||
            !usuario.PuedeAutenticarse ||
            !passwordHasher.Verify(request.Password, usuario.PasswordHash))
        {
            throw new UnauthorizedException(
                "AUTH_INVALID_CREDENTIALS",
                "Credenciales inválidas o usuario inactivo.");
        }

        var token = jwtTokenGenerator.GenerateToken(usuario);

        return new LoginResponse(
            token.AccessToken,
            token.ExpiresAtUtc,
            new AuthenticatedUserDto(
                usuario.Id,
                usuario.Correo,
                usuario.Nombre,
                usuario.Apellido,
                usuario.NombreCompleto,
                usuario.Rol.ToDatabaseValue(),
                usuario.Estado.ToDatabaseValue(),
                usuario.RequiereCambioPassword));
    }
}
