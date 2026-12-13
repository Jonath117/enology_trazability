using Enology.Domain.Common;

namespace Enology.Domain.Entities;

/// <summary>
/// Muestreo de madurez fenológica/azucarina previo a vendimia (HU-06, tabla <c>muestreos_madurez</c>).
/// </summary>
public sealed class MuestreoMadurez : SyncableEntity
{
    public const decimal MinBrix = 5.0m;
    public const decimal MaxBrix = 35.0m;
    public const decimal MinPh = 2.00m;
    public const decimal MaxPh = 5.00m;

    public Guid ProveedorParcelaId { get; private set; }
    public Guid UsuarioId { get; private set; }
    public DateTimeOffset FechaMuestreoUtc { get; private set; }
    public string VariedadUva { get; private set; } = string.Empty;
    public decimal GradosBrix { get; private set; }
    public decimal Ph { get; private set; }
    public decimal AcidezTotalGl { get; private set; }
    public string EstadoSanitario { get; private set; } = string.Empty;
    public bool AutorizadoCosecha { get; private set; }
    public string? Observaciones { get; private set; }

    private MuestreoMadurez()
    {
    }

    private MuestreoMadurez(
        Guid? id,
        DateTimeOffset? nowUtc,
        Guid proveedorParcelaId,
        Guid usuarioId,
        DateTimeOffset fechaMuestreoUtc,
        string variedadUva,
        decimal gradosBrix,
        decimal ph,
        decimal acidezTotalGl,
        string estadoSanitario,
        bool autorizadoCosecha,
        string? observaciones)
        : base(id, nowUtc)
    {
        ProveedorParcelaId = proveedorParcelaId;
        UsuarioId = usuarioId;
        FechaMuestreoUtc = fechaMuestreoUtc;
        VariedadUva = variedadUva;
        GradosBrix = gradosBrix;
        Ph = ph;
        AcidezTotalGl = acidezTotalGl;
        EstadoSanitario = estadoSanitario;
        AutorizadoCosecha = autorizadoCosecha;
        Observaciones = observaciones;
    }

    public static MuestreoMadurez Crear(
        Guid proveedorParcelaId,
        Guid usuarioId,
        DateTimeOffset fechaMuestreoUtc,
        string variedadUva,
        decimal gradosBrix,
        decimal ph,
        decimal acidezTotalGl,
        string estadoSanitario,
        bool autorizadoCosecha = false,
        string? observaciones = null,
        Guid? id = null,
        DateTimeOffset? nowUtc = null)
    {
        if (proveedorParcelaId == Guid.Empty)
        {
            throw new DomainException("MUESTREO_PARCELA_INVALIDA", "La parcela es obligatoria.");
        }
        if (usuarioId == Guid.Empty)
        {
            throw new DomainException("MUESTREO_USUARIO_INVALIDO", "El usuario que registra es obligatorio.");
        }
        if (string.IsNullOrWhiteSpace(variedadUva))
        {
            throw new DomainException("MUESTREO_VARIEDAD_INVALIDA", "La variedad de uva es obligatoria.");
        }
        if (gradosBrix < MinBrix || gradosBrix > MaxBrix)
        {
            throw new DomainException("MUESTREO_BRIX_FUERA_RANGO", $"Los grados °Brix deben estar entre {MinBrix} y {MaxBrix}.");
        }
        if (ph < MinPh || ph > MaxPh)
        {
            throw new DomainException("MUESTREO_PH_FUERA_RANGO", $"El pH debe estar entre {MinPh} y {MaxPh}.");
        }
        if (acidezTotalGl <= 0m)
        {
            throw new DomainException("MUESTREO_ACIDEZ_INVALIDA", "La acidez total (g/L) debe ser mayor que cero.");
        }
        if (string.IsNullOrWhiteSpace(estadoSanitario))
        {
            throw new DomainException("MUESTREO_ESTADO_SANITARIO_INVALIDO", "El estado sanitario es obligatorio.");
        }

        var obsTrimmed = string.IsNullOrWhiteSpace(observaciones) ? null : observaciones.Trim();

        return new MuestreoMadurez(
            id,
            nowUtc,
            proveedorParcelaId,
            usuarioId,
            fechaMuestreoUtc.ToUniversalTime(),
            variedadUva.Trim(),
            gradosBrix,
            ph,
            acidezTotalGl,
            estadoSanitario.Trim(),
            autorizadoCosecha,
            obsTrimmed);
    }

    public void AutorizarCosecha(bool autorizado, DateTimeOffset? nowUtc = null)
    {
        AutorizadoCosecha = autorizado;
        Touch(nowUtc);
    }
}
