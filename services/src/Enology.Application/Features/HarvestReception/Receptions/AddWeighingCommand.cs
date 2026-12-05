using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.HarvestReception.Receptions;

public sealed record AddWeighingCommand(
    Guid RecepcionUvaId,
    int UnidadesEnPesada,
    decimal InputPesoKg,
    decimal? TaraAplicadaKg = null) : IRequest<ReceptionDto>;

public sealed class AddWeighingCommandValidator : AbstractValidator<AddWeighingCommand>
{
    public AddWeighingCommandValidator()
    {
        RuleFor(x => x.RecepcionUvaId).NotEmpty();
        RuleFor(x => x.UnidadesEnPesada).GreaterThanOrEqualTo(1);
        RuleFor(x => x.InputPesoKg).GreaterThan(0m);
        RuleFor(x => x.TaraAplicadaKg)
            .GreaterThanOrEqualTo(0m)
            .When(x => x.TaraAplicadaKg.HasValue);
    }
}

public sealed class AddWeighingCommandHandler(IRecepcionUvaRepository repository)
    : IRequestHandler<AddWeighingCommand, ReceptionDto>
{
    public async Task<ReceptionDto> Handle(
        AddWeighingCommand request,
        CancellationToken cancellationToken)
    {
        var recepcion = await repository.GetByIdWithPesadasAsync(request.RecepcionUvaId, cancellationToken)
            ?? throw new NotFoundException(
                "RECEPCION_NO_ENCONTRADA",
                $"No se encontró la recepción '{request.RecepcionUvaId}'.");

        var pesada = recepcion.RegistrarPesada(
            request.UnidadesEnPesada,
            request.InputPesoKg,
            request.TaraAplicadaKg);

        await repository.AddPesadaAsync(pesada, cancellationToken);
        await repository.SaveChangesAsync(cancellationToken);

        return ReceptionDto.FromEntity(recepcion);
    }
}
