using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Common;
using Enology.Domain.Enums;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.Identity.Users;

public sealed record UpdateUserStatusCommand(
    Guid UserId,
    string Estado,
    Guid? ActorUserId = null) : IRequest<UserDto>;

public sealed class UpdateUserStatusCommandValidator : AbstractValidator<UpdateUserStatusCommand>
{
    public UpdateUserStatusCommandValidator()
    {
        RuleFor(x => x.UserId)
            .NotEmpty().WithMessage("El identificador del usuario es obligatorio.");

        RuleFor(x => x.Estado)
            .Must(e => e is "ACTIVO" or "INACTIVO" or "BLOQUEADO")
            .WithMessage("El estado debe ser 'ACTIVO', 'INACTIVO' o 'BLOQUEADO'.");
    }
}

public sealed class UpdateUserStatusCommandHandler(IUsuarioRepository usuarioRepository)
    : IRequestHandler<UpdateUserStatusCommand, UserDto>
{
    public async Task<UserDto> Handle(UpdateUserStatusCommand request, CancellationToken cancellationToken)
    {
        var usuario = await usuarioRepository.GetByIdAsync(request.UserId, cancellationToken)
            ?? throw new NotFoundException(
                "USUARIO_NO_ENCONTRADO",
                $"No se encontró el usuario con Id '{request.UserId}'.");

        var nuevoEstado = DomainEnumExtensions.ParseEstadoUsuario(request.Estado.Trim().ToUpperInvariant());
        if (request.ActorUserId.HasValue &&
            request.ActorUserId.Value == usuario.Id &&
            nuevoEstado != EstadoUsuario.Activo)
        {
            throw new DomainException(
                "USUARIO_AUTO_DESACTIVACION",
                "No puedes desactivar o bloquear tu propia cuenta activa.");
        }

        usuario.CambiarEstado(nuevoEstado);
        await usuarioRepository.SaveChangesAsync(cancellationToken);

        return UserDto.FromEntity(usuario);
    }
}
