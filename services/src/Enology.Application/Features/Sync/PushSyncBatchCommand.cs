using Enology.Application.Common.Interfaces;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.Sync;

public sealed record PushSyncBatchCommand(
    string DeviceId,
    IReadOnlyList<SyncChangeItemDto> Changes,
    Guid ActorUserId,
    string ActorRole) : IRequest<SyncPushResponseDto>;

public sealed class PushSyncBatchCommandValidator : AbstractValidator<PushSyncBatchCommand>
{
    public const int MaxBatchSize = 500;

    public PushSyncBatchCommandValidator()
    {
        RuleFor(x => x.DeviceId)
            .NotEmpty().WithMessage("El identificador del dispositivo es obligatorio.")
            .MaximumLength(128);

        RuleFor(x => x.ActorUserId)
            .NotEmpty().WithMessage("El usuario autenticado es obligatorio.");

        RuleFor(x => x.ActorRole)
            .NotEmpty().WithMessage("El rol del usuario es obligatorio.");

        RuleFor(x => x.Changes)
            .NotNull().WithMessage("La lista de cambios no puede ser nula.")
            .Must(c => c.Count <= MaxBatchSize)
            .WithMessage($"Cada lote de sincronización admite como máximo {MaxBatchSize} cambios.");

        RuleForEach(x => x.Changes).ChildRules(item =>
        {
            item.RuleFor(c => c.OutboxId).NotEmpty();
            item.RuleFor(c => c.EntityName).NotEmpty();
            item.RuleFor(c => c.EntityId).NotEmpty();
            item.RuleFor(c => c.Operation)
                .Must(op => op is "CREATE" or "UPDATE" or "DELETE")
                .WithMessage("La operación debe ser CREATE, UPDATE o DELETE.");
        });
    }
}

public sealed class PushSyncBatchCommandHandler(ISyncProcessor syncProcessor)
    : IRequestHandler<PushSyncBatchCommand, SyncPushResponseDto>
{
    public Task<SyncPushResponseDto> Handle(
        PushSyncBatchCommand request,
        CancellationToken cancellationToken)
    {
        return syncProcessor.PushAsync(
            new SyncPushRequestDto(request.DeviceId, request.Changes),
            request.ActorUserId,
            request.ActorRole,
            cancellationToken);
    }
}
