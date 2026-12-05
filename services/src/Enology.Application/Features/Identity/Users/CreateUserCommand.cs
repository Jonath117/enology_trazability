using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.Identity.Users;

public sealed record CreateUserCommand(
    string Nombre,
    string Apellido,
    string Correo,
    string Password,
    string Rol,
    bool RequiereCambioPassword = true) : IRequest<UserDto>;

public sealed class CreateUserCommandValidator : AbstractValidator<CreateUserCommand>
{
    public CreateUserCommandValidator()
    {
        RuleFor(x => x.Nombre)
            .NotEmpty().WithMessage("El nombre es obligatorio.")
            .MaximumLength(Usuario.MaxNombreLength);

        RuleFor(x => x.Apellido)
            .NotEmpty().WithMessage("El apellido es obligatorio.")
            .MaximumLength(Usuario.MaxApellidoLength);

        RuleFor(x => x.Correo)
            .NotEmpty().WithMessage("El correo electrónico es obligatorio.")
            .MaximumLength(Usuario.MaxCorreoLength)
            .EmailAddress().WithMessage("El correo electrónico no tiene un formato válido.");

        RuleFor(x => x.Password)
            .NotEmpty().WithMessage("La contraseña es obligatoria.")
            .MinimumLength(8).WithMessage("La contraseña debe tener al menos 8 caracteres.");

        RuleFor(x => x.Rol)
            .Must(r => r is "OPERARIO" or "ENOLOGO_JEFE")
            .WithMessage("El rol debe ser 'OPERARIO' o 'ENOLOGO_JEFE'.");
    }
}

public sealed class CreateUserCommandHandler(
    IUsuarioRepository usuarioRepository,
    IPasswordHasher passwordHasher)
    : IRequestHandler<CreateUserCommand, UserDto>
{
    public async Task<UserDto> Handle(CreateUserCommand request, CancellationToken cancellationToken)
    {
        var correoNormalizado = request.Correo.Trim().ToLowerInvariant();
        if (await usuarioRepository.ExistsByCorreoAsync(correoNormalizado, cancellationToken))
        {
            throw new ConflictException(
                "USUARIO_CORREO_DUPLICADO",
                $"Ya existe un usuario registrado con el correo '{correoNormalizado}'.");
        }

        var rol = DomainEnumExtensions.ParseRolUsuario(request.Rol.Trim().ToUpperInvariant());
        var hash = passwordHasher.Hash(request.Password);
        var usuario = Usuario.Crear(
            nombre: request.Nombre,
            apellido: request.Apellido,
            correo: correoNormalizado,
            passwordHash: hash,
            rol: rol,
            requiereCambioPassword: request.RequiereCambioPassword);

        await usuarioRepository.AddAsync(usuario, cancellationToken);
        await usuarioRepository.SaveChangesAsync(cancellationToken);

        return UserDto.FromEntity(usuario);
    }
}
