using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.Fermentation;

public sealed record ResolveOperationalAlertCommand(Guid AlertId) : IRequest<OperationalAlertDto>;

public sealed class ResolveOperationalAlertCommandValidator : AbstractValidator<ResolveOperationalAlertCommand>
{
    public ResolveOperationalAlertCommandValidator()
    {
        RuleFor(x => x.AlertId).NotEmpty();
    }
}

public sealed class ResolveOperationalAlertCommandHandler(
    IAlertaOperativaRepository repository,
    TimeProvider timeProvider)
    : IRequestHandler<ResolveOperationalAlertCommand, OperationalAlertDto>
{
    public async Task<OperationalAlertDto> Handle(
        ResolveOperationalAlertCommand request,
        CancellationToken cancellationToken)
    {
        var alert = await repository.GetByIdAsync(request.AlertId, cancellationToken)
            ?? throw new NotFoundException(
                "ALERTA_NO_ENCONTRADA",
                $"No se encontró la alerta operativa '{request.AlertId}'.");

        alert.MarcarAtendida(timeProvider.GetUtcNow());
        await repository.SaveChangesAsync(cancellationToken);

        return await repository.GetDtoByIdAsync(alert.Id, cancellationToken)
            ?? OperationalAlertDto.FromEntity(alert);
    }
}
