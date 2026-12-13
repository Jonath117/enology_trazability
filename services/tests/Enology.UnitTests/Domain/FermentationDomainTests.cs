using Enology.Domain.Common;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Domain;

public sealed class FermentationDomainTests
{
    [Fact]
    public void MedicionFermentacion_Create_DebeValidarRangosFisicoquimicosOiv()
    {
        var loteId = Guid.NewGuid();
        var userId = Guid.NewGuid();
        var now = DateTimeOffset.UtcNow;

        var valid = MedicionFermentacion.Create(
            loteId,
            userId,
            now,
            temperaturaC: 24.5m,
            densidadGl: 1045.0m,
            frioActivado: true,
            phLaboratorio: 3.45m,
            acidezTotalGl: 5.8m,
            acidezVolatilGl: 0.3m,
            azucarResidualGl: 12.0m,
            observaciones: "  Fermentación activa  ");

        valid.TemperaturaC.Should().Be(24.5m);
        valid.DensidadGl.Should().Be(1045.0m);
        valid.FrioActivado.Should().BeTrue();
        valid.Observaciones.Should().Be("Fermentación activa");

        var tempInvalid = () => MedicionFermentacion.Create(loteId, userId, now, 46.0m, 1050.0m, false);
        tempInvalid.Should().Throw<DomainException>().Where(e => e.Code == "MEDICION_TEMPERATURA_FUERA_RANGO");

        var densityInvalid = () => MedicionFermentacion.Create(loteId, userId, now, 22.0m, 980.0m, false);
        densityInvalid.Should().Throw<DomainException>().Where(e => e.Code == "MEDICION_DENSIDAD_FUERA_RANGO");

        var phInvalid = () => MedicionFermentacion.Create(loteId, userId, now, 22.0m, 1050.0m, false, phLaboratorio: 5.50m);
        phInvalid.Should().Throw<DomainException>().Where(e => e.Code == "MEDICION_PH_FUERA_RANGO");
    }

    [Fact]
    public void AlertaOperativa_MarcarAtendida_DebeSerIdempotenteYActualizarTimestamp()
    {
        var created = new DateTimeOffset(2026, 12, 5, 10, 0, 0, TimeSpan.Zero);
        var resolved = new DateTimeOffset(2026, 12, 5, 11, 30, 0, TimeSpan.Zero);

        var alerta = AlertaOperativa.CreateForFermentation(
            medicionFermentacionId: Guid.NewGuid(),
            tipoAlerta: TipoAlerta.TemperaturaAlta,
            severidad: SeveridadAlerta.Critica,
            mensaje: "Lote 2Sy26 alcanzó 30.1 °C",
            accionSugerida: "Activar camisa de frío",
            fechaGeneracionUtc: created,
            nowUtc: created);

        alerta.Atendida.Should().BeFalse();

        alerta.MarcarAtendida(resolved);
        alerta.Atendida.Should().BeTrue();
        alerta.UpdatedAtUtc.Should().Be(resolved);

        // Segunda invocación no debe sobrescribir UpdatedAtUtc
        alerta.MarcarAtendida(resolved.AddMinutes(15));
        alerta.UpdatedAtUtc.Should().Be(resolved);
    }
}
