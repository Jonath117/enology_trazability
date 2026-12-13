using Enology.Domain.Common;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Domain;

public sealed class RecepcionUvaAggregateTests
{
    [Fact]
    public void RegistrarPesadasYCerrar_DebeRecalcularTotalesYCerrarConLote()
    {
        var recepcion = RecepcionUva.Crear(
            Guid.NewGuid(),
            Guid.NewGuid(),
            "Syrah",
            ModoPesajeBalanza.PesoBrutoMenosTara,
            TipoContenedorPesaje.CajaEstandar,
            2.70m);

        var p1 = recepcion.RegistrarPesada(2, 32.70m);
        var p2 = recepcion.RegistrarPesada(2, 33.40m);

        p1.NumeroPesada.Should().Be(1);
        p2.NumeroPesada.Should().Be(2);
        recepcion.CantidadUnidadesTotales.Should().Be(4);
        recepcion.PesoBrutoTotalKg.Should().Be(66.10m);
        recepcion.TaraTotalKg.Should().Be(5.40m);
        recepcion.PesoNetoTotalKg.Should().Be(60.70m);

        var loteId = Guid.NewGuid();
        recepcion.CerrarYAsignarLote(loteId, 24.2m, 3.52m, 5.8m, "Sano");

        recepcion.Estado.Should().Be(EstadoRecepcion.Cerrada);
        recepcion.LoteVinoId.Should().Be(loteId);

        var afterClose = () => recepcion.RegistrarPesada(2, 30m);
        afterClose.Should().Throw<DomainException>()
            .Which.Code.Should().Be("RECEPCION_YA_CERRADA");
    }

    [Fact]
    public void CerrarYAsignarLote_DebeRechazarCuandoNoTienePesadas()
    {
        var recepcion = RecepcionUva.Crear(
            Guid.NewGuid(),
            Guid.NewGuid(),
            "Tannat",
            ModoPesajeBalanza.BalanzaTaradaNeto,
            TipoContenedorPesaje.TachoTrasvase,
            8.0m);

        var act = () => recepcion.CerrarYAsignarLote(Guid.NewGuid(), 24.0m, 3.5m);
        act.Should().Throw<DomainException>()
            .Which.Code.Should().Be("RECEPCION_SIN_PESADAS");
    }
}
