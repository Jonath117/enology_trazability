using Enology.Domain.Common;
using Enology.Domain.Enums;

namespace Enology.Domain.Entities;

/// <summary>
/// Raíz de Agregado compuesto de Planilla RB 06 (<c>RecepcionUva 1 *-- 1..* PesadaRecepcion</c>, ADR-008).
/// </summary>
public sealed class RecepcionUva : SyncableEntity
{
    private readonly List<PesadaRecepcion> _pesadas = [];

    public Guid ProveedorParcelaId { get; private set; }
    public Guid? MuestreoMadurezId { get; private set; }
    public Guid? LoteVinoId { get; private set; }
    public Guid UsuarioId { get; private set; }
    public DateTimeOffset FechaRecepcionUtc { get; private set; }
    public string VariedadUva { get; private set; } = string.Empty;
    public ModoPesajeBalanza ModoPesaje { get; private set; }
    public TipoContenedorPesaje TipoContenedor { get; private set; }
    public decimal TaraReferenciaContenedorKg { get; private set; }
    public int CantidadUnidadesTotales { get; private set; }
    public decimal PesoBrutoTotalKg { get; private set; }
    public decimal TaraTotalKg { get; private set; }
    public decimal PesoNetoTotalKg { get; private set; }
    public decimal? BrixIngreso { get; private set; }
    public decimal? PhIngreso { get; private set; }
    public decimal? AcidezIngresoGl { get; private set; }
    public string? EstadoSanitario { get; private set; }
    public EstadoRecepcion Estado { get; private set; }

    public IReadOnlyCollection<PesadaRecepcion> Pesadas => _pesadas.AsReadOnly();

    private RecepcionUva()
    {
    }

    private RecepcionUva(
        Guid? id,
        DateTimeOffset? nowUtc,
        Guid proveedorParcelaId,
        Guid? muestreoMadurezId,
        Guid usuarioId,
        DateTimeOffset fechaRecepcionUtc,
        string variedadUva,
        ModoPesajeBalanza modoPesaje,
        TipoContenedorPesaje tipoContenedor,
        decimal taraReferenciaContenedorKg)
        : base(id, nowUtc)
    {
        ProveedorParcelaId = proveedorParcelaId;
        MuestreoMadurezId = muestreoMadurezId;
        UsuarioId = usuarioId;
        FechaRecepcionUtc = fechaRecepcionUtc;
        VariedadUva = variedadUva;
        ModoPesaje = modoPesaje;
        TipoContenedor = tipoContenedor;
        TaraReferenciaContenedorKg = taraReferenciaContenedorKg;
        Estado = EstadoRecepcion.EnPesaje;
    }

    public static RecepcionUva Crear(
        Guid proveedorParcelaId,
        Guid usuarioId,
        string variedadUva,
        ModoPesajeBalanza modoPesaje,
        TipoContenedorPesaje tipoContenedor,
        decimal taraReferenciaContenedorKg,
        Guid? muestreoMadurezId = null,
        DateTimeOffset? fechaRecepcionUtc = null,
        Guid? id = null,
        DateTimeOffset? nowUtc = null)
    {
        if (proveedorParcelaId == Guid.Empty)
        {
            throw new DomainException("RECEPCION_PARCELA_INVALIDA", "La parcela de origen es obligatoria.");
        }
        if (usuarioId == Guid.Empty)
        {
            throw new DomainException("RECEPCION_USUARIO_INVALIDO", "El usuario que abre la recepción es obligatorio.");
        }
        if (string.IsNullOrWhiteSpace(variedadUva))
        {
            throw new DomainException("RECEPCION_VARIEDAD_INVALIDA", "La variedad de uva es obligatoria.");
        }
        if (!Enum.IsDefined(modoPesaje))
        {
            throw new DomainException("RECEPCION_MODO_PESAJE_INVALIDO", "El modo de pesaje es inválido.");
        }
        if (!Enum.IsDefined(tipoContenedor))
        {
            throw new DomainException("RECEPCION_CONTENEDOR_INVALIDO", "El tipo de contenedor es inválido.");
        }
        if (taraReferenciaContenedorKg < 0m)
        {
            throw new DomainException("RECEPCION_TARA_NEGATIVA", "La tara de referencia no puede ser negativa.");
        }

        var timestamp = nowUtc ?? DateTimeOffset.UtcNow;
        return new RecepcionUva(
            id,
            timestamp,
            proveedorParcelaId,
            muestreoMadurezId,
            usuarioId,
            (fechaRecepcionUtc ?? timestamp).ToUniversalTime(),
            variedadUva.Trim(),
            modoPesaje,
            tipoContenedor,
            Math.Round(taraReferenciaContenedorKg, 3, MidpointRounding.AwayFromZero));
    }

    public PesadaRecepcion RegistrarPesada(
        int unidadesEnPesada,
        decimal inputPesoKg,
        decimal? taraAplicadaKg = null,
        DateTimeOffset? fechaPesadaUtc = null,
        DateTimeOffset? nowUtc = null)
    {
        if (Estado != EstadoRecepcion.EnPesaje)
        {
            throw new DomainException("RECEPCION_YA_CERRADA", "No se pueden registrar pesadas en una recepción cerrada.");
        }

        var timestamp = nowUtc ?? DateTimeOffset.UtcNow;
        var nextNumber = _pesadas.Count == 0 ? 1 : _pesadas.Max(p => p.NumeroPesada) + 1;
        var taraEfectiva = taraAplicadaKg ?? TaraReferenciaContenedorKg;

        var pesada = PesadaRecepcion.Crear(
            Id,
            ModoPesaje,
            nextNumber,
            unidadesEnPesada,
            inputPesoKg,
            taraEfectiva,
            fechaPesadaUtc ?? timestamp,
            nowUtc: timestamp);

        _pesadas.Add(pesada);
        RecalcularTotales(timestamp);
        return pesada;
    }

    public void CerrarYAsignarLote(
        Guid loteVinoId,
        decimal brixIngreso,
        decimal phIngreso,
        decimal? acidezIngresoGl = null,
        string? estadoSanitario = null,
        DateTimeOffset? nowUtc = null)
    {
        if (Estado != EstadoRecepcion.EnPesaje)
        {
            throw new DomainException("RECEPCION_YA_CERRADA", "La recepción ya fue cerrada.");
        }
        if (_pesadas.Count == 0)
        {
            throw new DomainException("RECEPCION_SIN_PESADAS", "Debe registrar al menos una pesada antes de cerrar la recepción.");
        }
        if (loteVinoId == Guid.Empty)
        {
            throw new DomainException("RECEPCION_LOTE_INVALIDO", "El lote de vino asignado es obligatorio.");
        }
        if (brixIngreso < MuestreoMadurez.MinBrix || brixIngreso > MuestreoMadurez.MaxBrix)
        {
            throw new DomainException("RECEPCION_BRIX_FUERA_RANGO", $"El °Brix de ingreso debe estar entre {MuestreoMadurez.MinBrix} y {MuestreoMadurez.MaxBrix}.");
        }
        if (phIngreso < MuestreoMadurez.MinPh || phIngreso > MuestreoMadurez.MaxPh)
        {
            throw new DomainException("RECEPCION_PH_FUERA_RANGO", $"El pH de ingreso debe estar entre {MuestreoMadurez.MinPh} y {MuestreoMadurez.MaxPh}.");
        }
        if (acidezIngresoGl.HasValue && acidezIngresoGl.Value <= 0m)
        {
            throw new DomainException("RECEPCION_ACIDEZ_INVALIDA", "La acidez de ingreso debe ser mayor que cero.");
        }

        LoteVinoId = loteVinoId;
        BrixIngreso = brixIngreso;
        PhIngreso = phIngreso;
        AcidezIngresoGl = acidezIngresoGl;
        EstadoSanitario = string.IsNullOrWhiteSpace(estadoSanitario) ? "Sano" : estadoSanitario.Trim();
        Estado = EstadoRecepcion.Cerrada;
        Touch(nowUtc);
    }

    private void RecalcularTotales(DateTimeOffset timestamp)
    {
        CantidadUnidadesTotales = _pesadas.Sum(p => p.UnidadesEnPesada);
        PesoBrutoTotalKg = _pesadas.Sum(p => p.PesoBrutoKg);
        TaraTotalKg = _pesadas.Sum(p => p.TaraAplicadaKg);
        PesoNetoTotalKg = _pesadas.Sum(p => p.PesoNetoKg);
        Touch(timestamp);
    }
}
