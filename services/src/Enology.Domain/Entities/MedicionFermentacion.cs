using Enology.Domain.Common;

namespace Enology.Domain.Entities;

/// <summary>
/// Lectura de control fermentativo Append-Only (tabla <c>mediciones_fermentacion</c>).
/// </summary>
public sealed class MedicionFermentacion : SyncableEntity
{
    public Guid LoteVinoId { get; private set; }
    public Guid UsuarioId { get; private set; }
    public DateTimeOffset FechaMedicionUtc { get; private set; }
    public decimal TemperaturaC { get; private set; }
    public decimal DensidadGl { get; private set; }
    public bool FrioActivado { get; private set; }
    public decimal? PhLaboratorio { get; private set; }
    public decimal? AcidezTotalGl { get; private set; }
    public decimal? AcidezVolatilGl { get; private set; }
    public decimal? AzucarResidualGl { get; private set; }
    public string? Observaciones { get; private set; }

    private MedicionFermentacion()
    {
    }

    private MedicionFermentacion(
        Guid? id,
        DateTimeOffset? nowUtc,
        Guid loteVinoId,
        Guid usuarioId,
        DateTimeOffset fechaMedicionUtc,
        decimal temperaturaC,
        decimal densidadGl,
        bool frioActivado,
        decimal? phLaboratorio,
        decimal? acidezTotalGl,
        decimal? acidezVolatilGl,
        decimal? azucarResidualGl,
        string? observaciones)
        : base(id, nowUtc)
    {
        LoteVinoId = loteVinoId;
        UsuarioId = usuarioId;
        FechaMedicionUtc = fechaMedicionUtc;
        TemperaturaC = temperaturaC;
        DensidadGl = densidadGl;
        FrioActivado = frioActivado;
        PhLaboratorio = phLaboratorio;
        AcidezTotalGl = acidezTotalGl;
        AcidezVolatilGl = acidezVolatilGl;
        AzucarResidualGl = azucarResidualGl;
        Observaciones = observaciones;
    }

    public static MedicionFermentacion Create(
        Guid loteVinoId,
        Guid usuarioId,
        DateTimeOffset fechaMedicionUtc,
        decimal temperaturaC,
        decimal densidadGl,
        bool frioActivado,
        decimal? phLaboratorio = null,
        decimal? acidezTotalGl = null,
        decimal? acidezVolatilGl = null,
        decimal? azucarResidualGl = null,
        string? observaciones = null,
        Guid? id = null,
        DateTimeOffset? nowUtc = null)
    {
        if (loteVinoId == Guid.Empty)
        {
            throw new DomainException("MEDICION_LOTE_INVALIDO", "El lote de vino es obligatorio.");
        }
        if (usuarioId == Guid.Empty)
        {
            throw new DomainException("MEDICION_USUARIO_INVALIDO", "El usuario que registra la medición es obligatorio.");
        }
        if (temperaturaC < 0.0m || temperaturaC > 45.0m)
        {
            throw new DomainException(
                "MEDICION_TEMPERATURA_FUERA_RANGO",
                "Temperatura fuera de rango físico permitido [0.0 - 45.0 °C].");
        }
        if (densidadGl < 985.0m || densidadGl > 1150.0m)
        {
            throw new DomainException(
                "MEDICION_DENSIDAD_FUERA_RANGO",
                "Densidad fuera de rango enológico permitido [985.0 - 1150.0 g/L].");
        }
        if (phLaboratorio.HasValue && (phLaboratorio.Value < 2.00m || phLaboratorio.Value > 5.00m))
        {
            throw new DomainException(
                "MEDICION_PH_FUERA_RANGO",
                "El pH de laboratorio debe estar entre 2.00 y 5.00.");
        }
        if (acidezTotalGl.HasValue && acidezTotalGl.Value <= 0m)
        {
            throw new DomainException(
                "MEDICION_ACIDEZ_TOTAL_INVALIDA",
                "La acidez total debe ser mayor que cero.");
        }
        if (acidezVolatilGl.HasValue && acidezVolatilGl.Value < 0m)
        {
            throw new DomainException(
                "MEDICION_ACIDEZ_VOLATIL_INVALIDA",
                "La acidez volátil no puede ser negativa.");
        }
        if (azucarResidualGl.HasValue && azucarResidualGl.Value < 0m)
        {
            throw new DomainException(
                "MEDICION_AZUCAR_RESIDUAL_INVALIDO",
                "El azúcar residual no puede ser negativo.");
        }

        var trimmedObs = string.IsNullOrWhiteSpace(observaciones) ? null : observaciones.Trim();

        return new MedicionFermentacion(
            id,
            nowUtc,
            loteVinoId,
            usuarioId,
            fechaMedicionUtc,
            decimal.Round(temperaturaC, 2),
            decimal.Round(densidadGl, 2),
            frioActivado,
            phLaboratorio.HasValue ? decimal.Round(phLaboratorio.Value, 2) : null,
            acidezTotalGl.HasValue ? decimal.Round(acidezTotalGl.Value, 2) : null,
            acidezVolatilGl.HasValue ? decimal.Round(acidezVolatilGl.Value, 2) : null,
            azucarResidualGl.HasValue ? decimal.Round(azucarResidualGl.Value, 2) : null,
            trimmedObs);
    }
}
