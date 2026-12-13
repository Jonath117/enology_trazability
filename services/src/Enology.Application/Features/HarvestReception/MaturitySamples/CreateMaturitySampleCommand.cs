using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.HarvestReception.MaturitySamples;

public sealed record CreateMaturitySampleCommand(
    Guid ProveedorParcelaId,
    Guid ActorUserId,
    string ActorRole,
    decimal GradosBrix,
    decimal Ph,
    decimal AcidezTotalGl,
    string EstadoSanitario,
    bool AutorizadoCosecha = false,
    string? Observaciones = null,
    DateTimeOffset? FechaMuestreoUtc = null) : IRequest<MaturitySampleDto>;

public sealed class CreateMaturitySampleCommandValidator : AbstractValidator<CreateMaturitySampleCommand>
{
    public CreateMaturitySampleCommandValidator()
    {
        RuleFor(x => x.ProveedorParcelaId).NotEmpty();
        RuleFor(x => x.ActorUserId).NotEmpty();
        RuleFor(x => x.GradosBrix)
            .InclusiveBetween(MuestreoMadurez.MinBrix, MuestreoMadurez.MaxBrix)
            .WithMessage("Los grados °Brix deben estar entre 5.0 y 35.0.");
        RuleFor(x => x.Ph)
            .InclusiveBetween(MuestreoMadurez.MinPh, MuestreoMadurez.MaxPh)
            .WithMessage("El pH debe estar entre 2.00 y 5.00.");
        RuleFor(x => x.AcidezTotalGl)
            .GreaterThan(0m)
            .WithMessage("La acidez total debe ser mayor que cero.");
        RuleFor(x => x.EstadoSanitario)
            .NotEmpty().WithMessage("El estado sanitario es obligatorio.")
            .MaximumLength(120);
    }
}

public sealed class CreateMaturitySampleCommandHandler(
    IMuestreoMadurezRepository muestreoRepository,
    IProveedorParcelaRepository parcelaRepository)
    : IRequestHandler<CreateMaturitySampleCommand, MaturitySampleDto>
{
    public async Task<MaturitySampleDto> Handle(
        CreateMaturitySampleCommand request,
        CancellationToken cancellationToken)
    {
        var parcela = await parcelaRepository.GetByIdAsync(request.ProveedorParcelaId, cancellationToken)
            ?? throw new NotFoundException(
                "PARCELA_NO_ENCONTRADA",
                $"No se encontró la parcela '{request.ProveedorParcelaId}'.");

        var canAuthorize = string.Equals(request.ActorRole, "ENOLOGO_JEFE", StringComparison.Ordinal);
        var autorizado = canAuthorize && request.AutorizadoCosecha;

        var muestreo = MuestreoMadurez.Crear(
            proveedorParcelaId: parcela.Id,
            usuarioId: request.ActorUserId,
            fechaMuestreoUtc: request.FechaMuestreoUtc ?? DateTimeOffset.UtcNow,
            variedadUva: parcela.VariedadPrincipal,
            gradosBrix: request.GradosBrix,
            ph: request.Ph,
            acidezTotalGl: request.AcidezTotalGl,
            estadoSanitario: request.EstadoSanitario,
            autorizadoCosecha: autorizado,
            observaciones: request.Observaciones);

        await muestreoRepository.AddAsync(muestreo, cancellationToken);
        await muestreoRepository.SaveChangesAsync(cancellationToken);

        return MaturitySampleDto.FromEntity(muestreo);
    }
}
