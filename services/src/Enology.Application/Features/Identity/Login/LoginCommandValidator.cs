using Enology.Domain.Entities;
using FluentValidation;

namespace Enology.Application.Features.Identity.Login;

public sealed class LoginCommandValidator : AbstractValidator<LoginCommand>
{
    public LoginCommandValidator()
    {
        RuleFor(x => x.Correo)
            .NotEmpty().WithMessage("El correo electrónico es obligatorio.")
            .MaximumLength(Usuario.MaxCorreoLength)
            .WithMessage($"El correo electrónico no puede exceder {Usuario.MaxCorreoLength} caracteres.")
            .EmailAddress().WithMessage("El correo electrónico no tiene un formato válido.");

        RuleFor(x => x.Password)
            .NotEmpty().WithMessage("La contraseña es obligatoria.")
            .MinimumLength(6).WithMessage("La contraseña debe tener al menos 6 caracteres.")
            .MaximumLength(128).WithMessage("La contraseña no puede exceder 128 caracteres.");
    }
}
