using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.HarvestReception.MaturitySamples;

public sealed record AuthorizeHarvestCommand(
    Guid SampleId,
    bool Autorizado) : IRequest<MaturitySampleDto>;

public sealed class AuthorizeHarvestCommandValidator : AbstractValidator<AuthorizeHarvestCommand>
{
    public AuthorizeHarvestCommandValidator()
    {
        RuleFor(x => x.SampleId).NotEmpty();
    }
}

public sealed class AuthorizeHarvestCommandHandler(
    IMuestreoMadurezRepository repository,
    IRecepcionUvaRepository recepcionRepository)
    : IRequestHandler<AuthorizeHarvestCommand, MaturitySampleDto>
{
    public async Task<MaturitySampleDto> Handle(
        AuthorizeHarvestCommand request,
        CancellationToken cancellationToken)
    {
        var sample = await repository.GetByIdAsync(request.SampleId, cancellationToken)
            ?? throw new NotFoundException(
                "MUESTREO_NO_ENCONTRADO",
                $"No se encontró el muestreo '{request.SampleId}'.");

        if (!request.Autorizado)
        {
            var linkedCount = await recepcionRepository.CountByMuestreoMadurezIdAsync(sample.Id, cancellationToken);
            if (linkedCount > 0)
            {
                throw new ConflictException(
                    "MUESTREO_CON_RECEPCIONES_VINCULADAS",
                    $"No se puede revocar la autorización: existen {linkedCount} recepción(es) RB 06 vinculada(s). Registra un nuevo muestreo para pausar futuras cosechas.");
            }
        }

        sample.AutorizarCosecha(request.Autorizado);
        await repository.SaveChangesAsync(cancellationToken);

        return MaturitySampleDto.FromEntity(sample);
    }
}
