using Enology.Domain.Common;
using Enology.Domain.Enums;

namespace Enology.Domain.Entities;

/// <summary>
/// Lote de vino en proceso o crianza (tabla <c>lotes_vino</c>).
/// </summary>
public sealed class LoteVino : SyncableEntity
{
    public const int MaxCodigoLength = 60;

    public Guid ParametroFermentacionId { get; private set; }
    public Guid? RecipienteActualId { get; private set; }
    public string CodigoLote { get; private set; } = string.Empty;
    public int AnioCampana { get; private set; }
    public string VariedadUva { get; private set; } = string.Empty;
    public EtapaEnologica EtapaActual { get; private set; }
    public decimal RendimientoMostoLitros { get; private set; }
    public decimal CorreccionAzucarGl { get; private set; }
    public decimal CorreccionAcidezGl { get; private set; }
    public decimal VolumenActualLitros { get; private set; }
    public DateTimeOffset FechaInicioUtc { get; private set; }

    private LoteVino()
    {
    }

    private LoteVino(
        Guid? id,
        DateTimeOffset? nowUtc,
        Guid parametroFermentacionId,
        Guid? recipienteActualId,
        string codigoLote,
        int anioCampana,
        string variedadUva,
        EtapaEnologica etapaActual,
        decimal rendimientoMostoLitros,
        decimal correccionAzucarGl,
        decimal correccionAcidezGl,
        decimal volumenActualLitros,
        DateTimeOffset fechaInicioUtc)
        : base(id, nowUtc)
    {
        ParametroFermentacionId = parametroFermentacionId;
        RecipienteActualId = recipienteActualId;
        CodigoLote = codigoLote;
        AnioCampana = anioCampana;
        VariedadUva = variedadUva;
        EtapaActual = etapaActual;
        RendimientoMostoLitros = rendimientoMostoLitros;
        CorreccionAzucarGl = correccionAzucarGl;
        CorreccionAcidezGl = correccionAcidezGl;
        VolumenActualLitros = volumenActualLitros;
        FechaInicioUtc = fechaInicioUtc;
    }

    public static LoteVino Crear(
        Guid parametroFermentacionId,
        Guid? recipienteActualId,
        string codigoLote,
        int anioCampana,
        string variedadUva,
        EtapaEnologica etapaActual,
        decimal rendimientoMostoLitros,
        decimal volumenActualLitros,
        DateTimeOffset fechaInicioUtc,
        decimal correccionAzucarGl = 0m,
        decimal correccionAcidezGl = 0m,
        Guid? id = null,
        DateTimeOffset? nowUtc = null)
    {
        if (parametroFermentacionId == Guid.Empty)
        {
            throw new DomainException("LOTE_PERFIL_INVALIDO", "El perfil de fermentación es obligatorio.");
        }
        if (string.IsNullOrWhiteSpace(codigoLote) || codigoLote.Trim().Length > MaxCodigoLength)
        {
            throw new DomainException("LOTE_CODIGO_INVALIDO", "El código de lote es obligatorio (máx. 60 caracteres).");
        }
        if (anioCampana < 2000 || anioCampana > 2100)
        {
            throw new DomainException("LOTE_CAMPANA_INVALIDA", "El año de campaña debe estar entre 2000 y 2100.");
        }
        if (string.IsNullOrWhiteSpace(variedadUva))
        {
            throw new DomainException("LOTE_VARIEDAD_INVALIDA", "La variedad de uva es obligatoria.");
        }
        if (!Enum.IsDefined(etapaActual))
        {
            throw new DomainException("LOTE_ETAPA_INVALIDA", $"La etapa '{etapaActual}' no es válida.");
        }
        if (rendimientoMostoLitros < 0m || volumenActualLitros < 0m ||
            correccionAzucarGl < 0m || correccionAcidezGl < 0m)
        {
            throw new DomainException("LOTE_VOLUMEN_NEGATIVO", "Los volúmenes y correcciones no pueden ser negativos.");
        }

        return new LoteVino(
            id,
            nowUtc,
            parametroFermentacionId,
            recipienteActualId,
            codigoLote.Trim(),
            anioCampana,
            variedadUva.Trim(),
            etapaActual,
            rendimientoMostoLitros,
            correccionAzucarGl,
            correccionAcidezGl,
            volumenActualLitros,
            fechaInicioUtc.ToUniversalTime());
    }
}
