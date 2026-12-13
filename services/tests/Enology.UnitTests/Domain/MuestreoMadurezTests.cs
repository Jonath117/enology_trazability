using Enology.Domain.Common;
using Enology.Domain.Entities;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Domain;

public sealed class MuestreoMadurezTests
{
    [Fact]
    public void Crear_DebeValidarRangosOivYPermitirAutorizarCosecha()
    {
        var sample = MuestreoMadurez.Crear(
            proveedorParcelaId: Guid.NewGuid(),
            usuarioId: Guid.NewGuid(),
            fechaMuestreoUtc: DateTimeOffset.UtcNow,
            variedadUva: "Tannat",
            gradosBrix: 23.8m,
            ph: 3.45m,
            acidezTotalGl: 6.1m,
            estadoSanitario: "Óptimo",
            autorizadoCosecha: false);

        sample.AutorizadoCosecha.Should().BeFalse();

        sample.AutorizarCosecha(true);
        sample.AutorizadoCosecha.Should().BeTrue();
    }

    [Theory]
    [InlineData(4.9, 3.4, 5.5, "Sano")]
    [InlineData(35.1, 3.4, 5.5, "Sano")]
    [InlineData(23.0, 1.99, 5.5, "Sano")]
    [InlineData(23.0, 5.01, 5.5, "Sano")]
    [InlineData(23.0, 3.4, 0, "Sano")]
    [InlineData(23.0, 3.4, 5.5, "")]
    public void Crear_DebeLanzarDomainExceptionCuandoFueraDeRango(
        double brix,
        double ph,
        double acidez,
        string sanitario)
    {
        var act = () => MuestreoMadurez.Crear(
            Guid.NewGuid(),
            Guid.NewGuid(),
            DateTimeOffset.UtcNow,
            "Syrah",
            (decimal)brix,
            (decimal)ph,
            (decimal)acidez,
            sanitario);

        act.Should().Throw<DomainException>();
    }
}
