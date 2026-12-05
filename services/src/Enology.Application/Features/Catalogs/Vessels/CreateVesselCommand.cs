using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.Catalogs.Vessels;

public sealed record CreateVesselCommand(
    string CodigoRecipiente,
    string Tipo,
    string MaterialRoble,
    int CantidadUnidades,
    decimal CapacidadLitros,
    decimal VolumenOcupadoLitros = 0m) : IRequest<VesselDto>;

public sealed class CreateVesselCommandValidator : AbstractValidator<CreateVesselCommand>
{
    private static readonly string[] ValidTypes =
    [
        "TANQUE_ACERO", "GRUPO_BARRICAS", "CUBA_HORMIGON"
    ];

    private static readonly string[] ValidMaterials =
    [
        "ACERO_INOX", "ROBLE_FRANCES", "ROBLE_AMERICANO", "ROBLE_MIXTO"
    ];

    public CreateVesselCommandValidator()
    {
        RuleFor(x => x.CodigoRecipiente)
            .NotEmpty().WithMessage("El código del recipiente es obligatorio.")
            .MaximumLength(Recipiente.MaxCodigoLength);

        RuleFor(x => x.Tipo)
            .Must(t => ValidTypes.Contains(t))
            .WithMessage("El tipo de recipiente debe ser TANQUE_ACERO, GRUPO_BARRICAS o CUBA_HORMIGON.");

        RuleFor(x => x.MaterialRoble)
            .Must(m => ValidMaterials.Contains(m))
            .WithMessage("El material debe ser ACERO_INOX, ROBLE_FRANCES, ROBLE_AMERICANO o ROBLE_MIXTO.");

        RuleFor(x => x.CantidadUnidades)
            .GreaterThanOrEqualTo(1)
            .WithMessage("La cantidad de unidades debe ser al menos 1.");

        RuleFor(x => x.CapacidadLitros)
            .GreaterThan(0m)
            .WithMessage("La capacidad en litros debe ser mayor que cero.");

        RuleFor(x => x.VolumenOcupadoLitros)
            .GreaterThanOrEqualTo(0m)
            .LessThanOrEqualTo(x => x.CapacidadLitros)
            .WithMessage("El volumen ocupado debe estar entre 0 y la capacidad total.");
    }
}

public sealed class CreateVesselCommandHandler(IRecipienteRepository repository)
    : IRequestHandler<CreateVesselCommand, VesselDto>
{
    public async Task<VesselDto> Handle(CreateVesselCommand request, CancellationToken cancellationToken)
    {
        var codigoNormalizado = request.CodigoRecipiente.Trim();
        if (await repository.ExistsByCodigoAsync(codigoNormalizado, cancellationToken))
        {
            throw new ConflictException(
                "RECIPIENTE_CODIGO_DUPLICADO",
                $"Ya existe un recipiente con el código '{codigoNormalizado}'.");
        }

        var tipo = DomainEnumExtensions.ParseTipoRecipiente(request.Tipo.Trim().ToUpperInvariant());
        var material = DomainEnumExtensions.ParseMaterialRecipiente(request.MaterialRoble.Trim().ToUpperInvariant());
        var estado = request.VolumenOcupadoLitros > 0m
            ? EstadoRecipiente.Ocupado
            : EstadoRecipiente.Disponible;

        var recipiente = Recipiente.Crear(
            codigoRecipiente: codigoNormalizado,
            tipo: tipo,
            materialRoble: material,
            cantidadUnidades: request.CantidadUnidades,
            capacidadLitros: request.CapacidadLitros,
            volumenOcupadoLitros: request.VolumenOcupadoLitros,
            estado: estado);

        await repository.AddAsync(recipiente, cancellationToken);
        await repository.SaveChangesAsync(cancellationToken);

        return VesselDto.FromEntity(recipiente);
    }
}
