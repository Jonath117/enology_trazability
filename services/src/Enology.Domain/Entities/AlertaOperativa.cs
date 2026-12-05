using Enology.Domain.Common;
using Enology.Domain.Enums;

namespace Enology.Domain.Entities;

/// <summary>
/// Alerta operativa generada por reglas Edge o de inventario (tabla <c>alertas_operativas</c>).
/// </summary>
public sealed class AlertaOperativa : SyncableEntity
{
    public Guid? MedicionFermentacionId { get; private set; }
    public Guid? LoteInsumoId { get; private set; }
    public TipoAlerta TipoAlerta { get; private set; }
    public SeveridadAlerta Severidad { get; private set; }
    public string Mensaje { get; private set; } = string.Empty;
    public string AccionSugerida { get; private set; } = string.Empty;
    public DateTimeOffset FechaGeneracionUtc { get; private set; }
    public bool Atendida { get; private set; }

    private AlertaOperativa()
    {
    }

    private AlertaOperativa(
        Guid? id,
        DateTimeOffset? nowUtc,
        Guid? medicionFermentacionId,
        Guid? loteInsumoId,
        TipoAlerta tipoAlerta,
        SeveridadAlerta severidad,
        string mensaje,
        string accionSugerida,
        DateTimeOffset fechaGeneracionUtc,
        bool atendida)
        : base(id, nowUtc)
    {
        MedicionFermentacionId = medicionFermentacionId;
        LoteInsumoId = loteInsumoId;
        TipoAlerta = tipoAlerta;
        Severidad = severidad;
        Mensaje = mensaje;
        AccionSugerida = accionSugerida;
        FechaGeneracionUtc = fechaGeneracionUtc;
        Atendida = atendida;
    }

    public static AlertaOperativa CreateForFermentation(
        Guid medicionFermentacionId,
        TipoAlerta tipoAlerta,
        SeveridadAlerta severidad,
        string mensaje,
        string accionSugerida,
        DateTimeOffset fechaGeneracionUtc,
        DateTimeOffset? nowUtc = null,
        Guid? id = null)
    {
        if (medicionFermentacionId == Guid.Empty)
        {
            throw new DomainException("ALERTA_ORIGEN_INVALIDO", "La alerta de fermentación requiere el identificador de medición.");
        }
        if (string.IsNullOrWhiteSpace(mensaje))
        {
            throw new DomainException("ALERTA_MENSAJE_REQUERIDO", "El mensaje de la alerta es obligatorio.");
        }
        if (string.IsNullOrWhiteSpace(accionSugerida))
        {
            throw new DomainException("ALERTA_ACCION_REQUERIDA", "La acción sugerida de la alerta es obligatoria.");
        }

        return new AlertaOperativa(
            id,
            nowUtc,
            medicionFermentacionId,
            null,
            tipoAlerta,
            severidad,
            mensaje.Trim(),
            accionSugerida.Trim(),
            fechaGeneracionUtc,
            false);
    }

    public void MarcarAtendida(DateTimeOffset? nowUtc = null)
    {
        if (Atendida)
        {
            return;
        }

        Atendida = true;
        Touch(nowUtc);
    }
}
