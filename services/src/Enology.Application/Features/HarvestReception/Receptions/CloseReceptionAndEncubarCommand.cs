using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Common;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.HarvestReception.Receptions;

public sealed record CloseReceptionAndEncubarCommand(
    Guid RecepcionUvaId,
    Guid RecipienteId,
    Guid ParametroFermentacionId,
    string CodigoLote,
    decimal BrixIngreso,
    decimal PhIngreso,
    decimal? AcidezIngresoGl,
    decimal MostoLitros,
    string? EstadoSanitario = null) : IRequest<CloseReceptionResponse>;

public sealed class CloseReceptionAndEncubarCommandValidator
    : AbstractValidator<CloseReceptionAndEncubarCommand>
{
    public CloseReceptionAndEncubarCommandValidator()
    {
        RuleFor(x => x.RecepcionUvaId).NotEmpty();
        RuleFor(x => x.RecipienteId).NotEmpty();
        RuleFor(x => x.ParametroFermentacionId).NotEmpty();
        RuleFor(x => x.CodigoLote).NotEmpty().MaximumLength(LoteVino.MaxCodigoLength);
        RuleFor(x => x.BrixIngreso).InclusiveBetween(MuestreoMadurez.MinBrix, MuestreoMadurez.MaxBrix);
        RuleFor(x => x.PhIngreso).InclusiveBetween(MuestreoMadurez.MinPh, MuestreoMadurez.MaxPh);
        RuleFor(x => x.AcidezIngresoGl).GreaterThan(0m).When(x => x.AcidezIngresoGl.HasValue);
        RuleFor(x => x.MostoLitros).GreaterThan(0m);
    }
}

public sealed class CloseReceptionAndEncubarCommandHandler(
    IRecepcionUvaRepository recepcionRepository,
    IRecipienteRepository recipienteRepository,
    IParametroFermentacionRepository perfilRepository,
    ILoteVinoRepository loteRepository)
    : IRequestHandler<CloseReceptionAndEncubarCommand, CloseReceptionResponse>
{
    public async Task<CloseReceptionResponse> Handle(
        CloseReceptionAndEncubarCommand request,
        CancellationToken cancellationToken)
    {
        var recepcion = await recepcionRepository.GetByIdWithPesadasAsync(request.RecepcionUvaId, cancellationToken)
            ?? throw new NotFoundException(
                "RECEPCION_NO_ENCONTRADA",
                $"No se encontró la recepción '{request.RecepcionUvaId}'.");

        var vessel = await recipienteRepository.GetByIdAsync(request.RecipienteId, cancellationToken)
            ?? throw new NotFoundException(
                "RECIPIENTE_NO_ENCONTRADO",
                $"No se encontró el recipiente '{request.RecipienteId}'.");

        if (vessel.Estado != EstadoRecipiente.Disponible)
        {
            throw new DomainException(
                "RECIPIENTE_NO_DISPONIBLE",
                $"El recipiente '{vessel.CodigoRecipiente}' no está DISPONIBLE.");
        }

        var nuevoVolumen = vessel.VolumenOcupadoLitros + request.MostoLitros;
        if (nuevoVolumen > vessel.CapacidadLitros)
        {
            throw new DomainException(
                "RECIPIENTE_CAPACIDAD_EXCEDIDA",
                $"El volumen ({nuevoVolumen} L) excede la capacidad de '{vessel.CodigoRecipiente}' ({vessel.CapacidadLitros} L).");
        }

        var profile = await perfilRepository.GetByIdAsync(request.ParametroFermentacionId, cancellationToken)
            ?? throw new NotFoundException(
                "PERFIL_NO_ENCONTRADO",
                $"No se encontró el perfil de fermentación '{request.ParametroFermentacionId}'.");

        var now = DateTimeOffset.UtcNow;
        var codigoNorm = request.CodigoLote.Trim();
        if (await loteRepository.ExistsByCodigoYCampanaAsync(codigoNorm, now.Year, cancellationToken))
        {
            throw new ConflictException(
                "LOTE_CODIGO_DUPLICADO",
                $"Ya existe un lote '{codigoNorm}' en la campaña {now.Year}.");
        }

        var lote = LoteVino.Crear(
            parametroFermentacionId: profile.Id,
            recipienteActualId: vessel.Id,
            codigoLote: codigoNorm,
            anioCampana: now.Year,
            variedadUva: recepcion.VariedadUva,
            etapaActual: EtapaEnologica.Fermentacion,
            rendimientoMostoLitros: request.MostoLitros,
            volumenActualLitros: request.MostoLitros,
            fechaInicioUtc: now,
            nowUtc: now);

        recepcion.CerrarYAsignarLote(
            lote.Id,
            request.BrixIngreso,
            request.PhIngreso,
            request.AcidezIngresoGl,
            request.EstadoSanitario,
            now);

        vessel.ActualizarVolumenOcupado(nuevoVolumen, now);

        await loteRepository.AddAsync(lote, cancellationToken);
        await recepcionRepository.SaveChangesAsync(cancellationToken);

        return new CloseReceptionResponse(
            ReceptionDto.FromEntity(recepcion),
            WineLotDto.FromEntity(lote));
    }
}
