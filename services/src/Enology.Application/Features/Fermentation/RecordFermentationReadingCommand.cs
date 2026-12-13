using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentValidation;
using MediatR;

namespace Enology.Application.Features.Fermentation;

public sealed record RecordFermentationReadingCommand(
    Guid LoteVinoId,
    Guid ActorUserId,
    decimal TemperaturaC,
    decimal DensidadGl,
    bool FrioActivado = false,
    DateTimeOffset? FechaMedicionUtc = null,
    decimal? PhLaboratorio = null,
    decimal? AcidezTotalGl = null,
    decimal? AcidezVolatilGl = null,
    decimal? AzucarResidualGl = null,
    string? Observaciones = null) : IRequest<RecordFermentationReadingResultDto>;

public sealed class RecordFermentationReadingCommandValidator : AbstractValidator<RecordFermentationReadingCommand>
{
    public RecordFermentationReadingCommandValidator()
    {
        RuleFor(x => x.LoteVinoId).NotEmpty();
        RuleFor(x => x.ActorUserId).NotEmpty();
        RuleFor(x => x.TemperaturaC)
            .InclusiveBetween(0.0m, 45.0m)
            .WithMessage("Temperatura fuera de rango físico permitido [0.0 - 45.0 °C].");
        RuleFor(x => x.DensidadGl)
            .InclusiveBetween(985.0m, 1150.0m)
            .WithMessage("Densidad fuera de rango enológico permitido [985.0 - 1150.0 g/L].");
        RuleFor(x => x.PhLaboratorio)
            .InclusiveBetween(2.00m, 5.00m)
            .When(x => x.PhLaboratorio.HasValue);
        RuleFor(x => x.AcidezTotalGl)
            .GreaterThan(0m)
            .When(x => x.AcidezTotalGl.HasValue);
        RuleFor(x => x.AcidezVolatilGl)
            .GreaterThanOrEqualTo(0m)
            .When(x => x.AcidezVolatilGl.HasValue);
        RuleFor(x => x.AzucarResidualGl)
            .GreaterThanOrEqualTo(0m)
            .When(x => x.AzucarResidualGl.HasValue);
    }
}

public sealed class RecordFermentationReadingCommandHandler(
    ILoteVinoRepository loteRepository,
    IParametroFermentacionRepository profileRepository,
    IMedicionFermentacionRepository medicionRepository,
    IAlertaOperativaRepository alertaRepository,
    TimeProvider timeProvider)
    : IRequestHandler<RecordFermentationReadingCommand, RecordFermentationReadingResultDto>
{
    public async Task<RecordFermentationReadingResultDto> Handle(
        RecordFermentationReadingCommand request,
        CancellationToken cancellationToken)
    {
        var lote = await loteRepository.GetByIdAsync(request.LoteVinoId, cancellationToken)
            ?? throw new NotFoundException(
                "LOTE_NO_ENCONTRADO",
                $"No se encontró el lote de vino '{request.LoteVinoId}'.");

        var profile = await profileRepository.GetByIdAsync(lote.ParametroFermentacionId, cancellationToken)
            ?? throw new NotFoundException(
                "PERFIL_FERMENTACION_NO_ENCONTRADO",
                $"No se encontró el perfil térmico '{lote.ParametroFermentacionId}' asociado al lote.");

        var now = timeProvider.GetUtcNow();
        var fechaMedicion = (request.FechaMedicionUtc ?? now).ToUniversalTime();

        var existingReadings = await medicionRepository.ListByLoteAsync(lote.Id, cancellationToken);
        var priorOrdered = existingReadings
            .Where(r => r.FechaMedicionUtc <= fechaMedicion)
            .OrderByDescending(r => r.FechaMedicionUtc)
            .ToList();

        var latestPrior = priorOrdered.FirstOrDefault();
        var densityIncreaseWarning = latestPrior is not null && request.DensidadGl > latestPrior.DensidadGl;

        var medicion = MedicionFermentacion.Create(
            loteVinoId: lote.Id,
            usuarioId: request.ActorUserId,
            fechaMedicionUtc: fechaMedicion,
            temperaturaC: request.TemperaturaC,
            densidadGl: request.DensidadGl,
            frioActivado: request.FrioActivado,
            phLaboratorio: request.PhLaboratorio,
            acidezTotalGl: request.AcidezTotalGl,
            acidezVolatilGl: request.AcidezVolatilGl,
            azucarResidualGl: request.AzucarResidualGl,
            observaciones: request.Observaciones,
            nowUtc: now);

        var alerts = EvaluateRules(lote, profile, medicion, priorOrdered, now);

        await medicionRepository.AddAsync(medicion, cancellationToken);
        if (alerts.Count > 0)
        {
            await alertaRepository.AddRangeAsync(alerts, cancellationToken);
        }

        await medicionRepository.SaveChangesAsync(cancellationToken);

        return new RecordFermentationReadingResultDto(
            FermentationReadingDto.FromEntity(medicion),
            densityIncreaseWarning,
            alerts.Select(a => OperationalAlertDto.FromEntity(a, lote.Id, lote.CodigoLote)).ToList());
    }

    private static List<AlertaOperativa> EvaluateRules(
        LoteVino lote,
        ParametroFermentacion profile,
        MedicionFermentacion reading,
        IReadOnlyList<MedicionFermentacion> priorDescending,
        DateTimeOffset nowUtc)
    {
        var alerts = new List<AlertaOperativa>();

        if (reading.TemperaturaC > profile.TempMaxC)
        {
            alerts.Add(AlertaOperativa.CreateForFermentation(
                medicionFermentacionId: reading.Id,
                tipoAlerta: TipoAlerta.TemperaturaAlta,
                severidad: SeveridadAlerta.Critica,
                mensaje: $"Lote {lote.CodigoLote} alcanzó {reading.TemperaturaC:F1} °C (máx {profile.TempMaxC:F1} °C).",
                accionSugerida: "Activar camisa de frío (S/Frío) y evaluar remontado.",
                fechaGeneracionUtc: nowUtc,
                nowUtc: nowUtc));
        }
        else if (reading.TemperaturaC < profile.TempMinC)
        {
            var severe = reading.TemperaturaC < (profile.TempMinC - 3.0m);
            alerts.Add(AlertaOperativa.CreateForFermentation(
                medicionFermentacionId: reading.Id,
                tipoAlerta: TipoAlerta.TemperaturaBaja,
                severidad: severe ? SeveridadAlerta.Critica : SeveridadAlerta.Advertencia,
                mensaje: $"Lote {lote.CodigoLote} bajó a {reading.TemperaturaC:F1} °C (mín {profile.TempMinC:F1} °C).",
                accionSugerida: "Desactivar frío y monitorear riesgo de parada fermentativa.",
                fechaGeneracionUtc: nowUtc,
                nowUtc: nowUtc));
        }

        if (reading.DensidadGl > 1005.0m && priorDescending.Count > 0)
        {
            var baseline = priorDescending.FirstOrDefault(
                r => (reading.FechaMedicionUtc - r.FechaMedicionUtc).TotalHours >= 20.0);

            if (baseline is not null)
            {
                var drop = baseline.DensidadGl - reading.DensidadGl;
                if (drop < profile.DeltaDensidadMinDiaria)
                {
                    alerts.Add(AlertaOperativa.CreateForFermentation(
                        medicionFermentacionId: reading.Id,
                        tipoAlerta: TipoAlerta.EstancamientoDensidad,
                        severidad: SeveridadAlerta.Critica,
                        mensaje: $"Posible parada fermentativa en {lote.CodigoLote}: caída Δ={drop:F1} g/L (< {profile.DeltaDensidadMinDiaria:F1} g/L/día).",
                        accionSugerida: "Verificar temperatura, oxigenación por remontado abierto y nutrientes.",
                        fechaGeneracionUtc: nowUtc,
                        nowUtc: nowUtc));
                }
            }
        }

        return alerts;
    }
}
