using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.Catalogs.FermentationProfiles;

public sealed record CreateFermentationProfileCommand(
    string NombrePerfil,
    string EstiloVino,
    decimal TempMinC,
    decimal TempMaxC,
    decimal DeltaDensidadMinDiaria,
    int FrecuenciaMedicionHoras) : IRequest<FermentationProfileDto>;

public sealed class CreateFermentationProfileCommandValidator
    : AbstractValidator<CreateFermentationProfileCommand>
{
    private static readonly string[] ValidStyles =
    [
        "BLANCO", "ROSADO", "TINTO_JOVEN", "TINTO_CRIANZA", "ESPUMOSO", "DULCE_NATURAL"
    ];

    public CreateFermentationProfileCommandValidator()
    {
        RuleFor(x => x.NombrePerfil)
            .NotEmpty().WithMessage("El nombre del perfil es obligatorio.")
            .MaximumLength(ParametroFermentacion.MaxNombrePerfilLength);

        RuleFor(x => x.EstiloVino)
            .Must(s => ValidStyles.Contains(s))
            .WithMessage("El estilo de vino no es válido.");

        RuleFor(x => x.TempMinC)
            .InclusiveBetween(ParametroFermentacion.MinTemperaturaC, ParametroFermentacion.MaxTemperaturaC)
            .WithMessage("La temperatura mínima debe estar entre 0 y 45 °C.");

        RuleFor(x => x.TempMaxC)
            .InclusiveBetween(ParametroFermentacion.MinTemperaturaC, ParametroFermentacion.MaxTemperaturaC)
            .WithMessage("La temperatura máxima debe estar entre 0 y 45 °C.")
            .GreaterThan(x => x.TempMinC)
            .WithMessage("La temperatura máxima debe ser mayor que la temperatura mínima.");

        RuleFor(x => x.DeltaDensidadMinDiaria)
            .GreaterThan(0m)
            .WithMessage("El delta mínimo diario de densidad debe ser mayor que cero.");

        RuleFor(x => x.FrecuenciaMedicionHoras)
            .InclusiveBetween(ParametroFermentacion.MinFrecuenciaHoras, ParametroFermentacion.MaxFrecuenciaHoras)
            .WithMessage("La frecuencia de medición debe estar entre 1 y 24 horas.");
    }
}

public sealed class CreateFermentationProfileCommandHandler(
    IParametroFermentacionRepository repository)
    : IRequestHandler<CreateFermentationProfileCommand, FermentationProfileDto>
{
    public async Task<FermentationProfileDto> Handle(
        CreateFermentationProfileCommand request,
        CancellationToken cancellationToken)
    {
        var nombreNormalizado = request.NombrePerfil.Trim();
        if (await repository.ExistsByNombreAsync(nombreNormalizado, cancellationToken))
        {
            throw new ConflictException(
                "PERFIL_NOMBRE_DUPLICADO",
                $"Ya existe un perfil térmico con el nombre '{nombreNormalizado}'.");
        }

        var estilo = DomainEnumExtensions.ParseEstiloVino(request.EstiloVino.Trim().ToUpperInvariant());
        var perfil = ParametroFermentacion.Crear(
            nombrePerfil: nombreNormalizado,
            estiloVino: estilo,
            tempMinC: request.TempMinC,
            tempMaxC: request.TempMaxC,
            deltaDensidadMinDiaria: request.DeltaDensidadMinDiaria,
            frecuenciaMedicionHoras: request.FrecuenciaMedicionHoras);

        await repository.AddAsync(perfil, cancellationToken);
        await repository.SaveChangesAsync(cancellationToken);

        return FermentationProfileDto.FromEntity(perfil);
    }
}
