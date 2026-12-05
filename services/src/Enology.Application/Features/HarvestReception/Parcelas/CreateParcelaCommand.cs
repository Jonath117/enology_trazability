using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.HarvestReception.Parcelas;

public sealed record CreateParcelaCommand(
    string NombreProveedor,
    string CodigoParcela,
    string UbicacionVinedo,
    string VariedadPrincipal) : IRequest<ParcelaDto>;

public sealed class CreateParcelaCommandValidator : AbstractValidator<CreateParcelaCommand>
{
    public CreateParcelaCommandValidator()
    {
        RuleFor(x => x.NombreProveedor)
            .NotEmpty().MaximumLength(ProveedorParcela.MaxProveedorLength);
        RuleFor(x => x.CodigoParcela)
            .NotEmpty().MaximumLength(ProveedorParcela.MaxCodigoLength);
        RuleFor(x => x.UbicacionVinedo)
            .NotEmpty().MaximumLength(ProveedorParcela.MaxUbicacionLength);
        RuleFor(x => x.VariedadPrincipal)
            .NotEmpty().MaximumLength(ProveedorParcela.MaxVariedadLength);
    }
}

public sealed class CreateParcelaCommandHandler(IProveedorParcelaRepository repository)
    : IRequestHandler<CreateParcelaCommand, ParcelaDto>
{
    public async Task<ParcelaDto> Handle(CreateParcelaCommand request, CancellationToken cancellationToken)
    {
        var codigoNorm = request.CodigoParcela.Trim();
        if (await repository.ExistsByCodigoAsync(codigoNorm, cancellationToken))
        {
            throw new ConflictException(
                "PARCELA_CODIGO_DUPLICADO",
                $"Ya existe una parcela registrada con el código '{codigoNorm}'.");
        }

        var parcela = ProveedorParcela.Crear(
            request.NombreProveedor,
            codigoNorm,
            request.UbicacionVinedo,
            request.VariedadPrincipal);

        await repository.AddAsync(parcela, cancellationToken);
        await repository.SaveChangesAsync(cancellationToken);

        return ParcelaDto.FromEntity(parcela);
    }
}
