using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.HarvestReception.Receptions;

public sealed record OpenReceptionCommand(
    Guid ProveedorParcelaId,
    Guid ActorUserId,
    string ModoPesaje,
    string TipoContenedor,
    decimal TaraReferenciaContenedorKg,
    Guid? MuestreoMadurezId = null) : IRequest<ReceptionDto>;

public sealed class OpenReceptionCommandValidator : AbstractValidator<OpenReceptionCommand>
{
    public OpenReceptionCommandValidator()
    {
        RuleFor(x => x.ProveedorParcelaId).NotEmpty();
        RuleFor(x => x.ActorUserId).NotEmpty();
        RuleFor(x => x.ModoPesaje)
            .Must(m => m is "BALANZA_TARADA_NETO" or "PESO_BRUTO_MENOS_TARA")
            .WithMessage("El modo de pesaje debe ser BALANZA_TARADA_NETO o PESO_BRUTO_MENOS_TARA.");
        RuleFor(x => x.TipoContenedor)
            .Must(c => c is "CAJA_ESTANDAR" or "TACHO_TRASVASE" or "OTRO")
            .WithMessage("El tipo de contenedor debe ser CAJA_ESTANDAR, TACHO_TRASVASE u OTRO.");
        RuleFor(x => x.TaraReferenciaContenedorKg).GreaterThanOrEqualTo(0m);
    }
}

public sealed class OpenReceptionCommandHandler(
    IRecepcionUvaRepository recepcionRepository,
    IProveedorParcelaRepository parcelaRepository)
    : IRequestHandler<OpenReceptionCommand, ReceptionDto>
{
    public async Task<ReceptionDto> Handle(
        OpenReceptionCommand request,
        CancellationToken cancellationToken)
    {
        var parcela = await parcelaRepository.GetByIdAsync(request.ProveedorParcelaId, cancellationToken)
            ?? throw new NotFoundException(
                "PARCELA_NO_ENCONTRADA",
                $"No se encontró la parcela '{request.ProveedorParcelaId}'.");

        var recepcion = RecepcionUva.Crear(
            proveedorParcelaId: parcela.Id,
            usuarioId: request.ActorUserId,
            variedadUva: parcela.VariedadPrincipal,
            modoPesaje: DomainEnumExtensions.ParseModoPesajeBalanza(request.ModoPesaje),
            tipoContenedor: DomainEnumExtensions.ParseTipoContenedorPesaje(request.TipoContenedor),
            taraReferenciaContenedorKg: request.TaraReferenciaContenedorKg,
            muestreoMadurezId: request.MuestreoMadurezId);

        await recepcionRepository.AddAsync(recepcion, cancellationToken);
        await recepcionRepository.SaveChangesAsync(cancellationToken);

        return ReceptionDto.FromEntity(recepcion);
    }
}
