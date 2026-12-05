using Enology.Domain.Entities;
using Enology.Domain.Enums;

namespace Enology.Application.Features.HarvestReception.Receptions;

public sealed record ReceptionWeighingDto(
    Guid Id,
    int NumeroPesada,
    int UnidadesEnPesada,
    decimal PesoBrutoKg,
    decimal TaraAplicadaKg,
    decimal PesoNetoKg,
    DateTimeOffset FechaPesadaUtc)
{
    public static ReceptionWeighingDto FromEntity(PesadaRecepcion p) => new(
        p.Id,
        p.NumeroPesada,
        p.UnidadesEnPesada,
        p.PesoBrutoKg,
        p.TaraAplicadaKg,
        p.PesoNetoKg,
        p.FechaPesadaUtc);
}

public sealed record ReceptionDto(
    Guid Id,
    Guid ProveedorParcelaId,
    Guid? MuestreoMadurezId,
    Guid? LoteVinoId,
    Guid UsuarioId,
    DateTimeOffset FechaRecepcionUtc,
    string VariedadUva,
    string ModoPesaje,
    string TipoContenedor,
    decimal TaraReferenciaContenedorKg,
    int CantidadUnidadesTotales,
    decimal PesoBrutoTotalKg,
    decimal TaraTotalKg,
    decimal PesoNetoTotalKg,
    decimal? BrixIngreso,
    decimal? PhIngreso,
    decimal? AcidezIngresoGl,
    string? EstadoSanitario,
    string Estado,
    IReadOnlyList<ReceptionWeighingDto> Pesadas)
{
    public static ReceptionDto FromEntity(RecepcionUva r) => new(
        r.Id,
        r.ProveedorParcelaId,
        r.MuestreoMadurezId,
        r.LoteVinoId,
        r.UsuarioId,
        r.FechaRecepcionUtc,
        r.VariedadUva,
        r.ModoPesaje.ToDatabaseValue(),
        r.TipoContenedor.ToDatabaseValue(),
        r.TaraReferenciaContenedorKg,
        r.CantidadUnidadesTotales,
        r.PesoBrutoTotalKg,
        r.TaraTotalKg,
        r.PesoNetoTotalKg,
        r.BrixIngreso,
        r.PhIngreso,
        r.AcidezIngresoGl,
        r.EstadoSanitario,
        r.Estado.ToDatabaseValue(),
        r.Pesadas.OrderByDescending(p => p.NumeroPesada).Select(ReceptionWeighingDto.FromEntity).ToList());
}

public sealed record WineLotDto(
    Guid Id,
    Guid ParametroFermentacionId,
    Guid? RecipienteActualId,
    string CodigoLote,
    int AnioCampana,
    string VariedadUva,
    string EtapaActual,
    decimal VolumenActualLitros,
    DateTimeOffset FechaInicioUtc)
{
    public static WineLotDto FromEntity(LoteVino l) => new(
        l.Id,
        l.ParametroFermentacionId,
        l.RecipienteActualId,
        l.CodigoLote,
        l.AnioCampana,
        l.VariedadUva,
        l.EtapaActual.ToDatabaseValue(),
        l.VolumenActualLitros,
        l.FechaInicioUtc);
}

public sealed record CloseReceptionResponse(
    ReceptionDto Reception,
    WineLotDto WineLot);
