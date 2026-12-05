using Enology.Domain.Common;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Domain;

public sealed class ParametroFermentacionTests
{
    private static readonly DateTimeOffset FixedNow = new(2026, 12, 1, 12, 0, 0, TimeSpan.Zero);

    [Fact]
    public void Crear_DebePersistirPropiedadesValidasYRecortarNombre()
    {
        var perfil = ParametroFermentacion.Crear(
            nombrePerfil: "  Tinto Crianza Altura  ",
            estiloVino: EstiloVino.TintoCrianza,
            tempMinC: 22m,
            tempMaxC: 28m,
            deltaDensidadMinDiaria: 4.0m,
            frecuenciaMedicionHoras: 8,
            nowUtc: FixedNow);

        perfil.NombrePerfil.Should().Be("Tinto Crianza Altura");
        perfil.EstiloVino.Should().Be(EstiloVino.TintoCrianza);
        perfil.TempMinC.Should().Be(22m);
        perfil.TempMaxC.Should().Be(28m);
        perfil.DeltaDensidadMinDiaria.Should().Be(4.0m);
        perfil.FrecuenciaMedicionHoras.Should().Be(8);
        perfil.CreatedAtUtc.Should().Be(FixedNow);
    }

    [Theory]
    [InlineData(-0.1, 20.0)]
    [InlineData(20.0, 45.1)]
    [InlineData(25.0, 25.0)]
    [InlineData(28.0, 22.0)]
    public void Crear_DebeLanzarDomainExceptionCuandoRangoTemperaturaEsInvalido(double minT, double maxT)
    {
        var act = () => ParametroFermentacion.Crear(
            "Perfil Test",
            EstiloVino.Blanco,
            (decimal)minT,
            (decimal)maxT,
            3.5m,
            8);

        act.Should().Throw<DomainException>();
    }

    [Theory]
    [InlineData(0)]
    [InlineData(-1.5)]
    public void Crear_DebeLanzarDomainExceptionCuandoDeltaDensidadNoEsPositivo(double delta)
    {
        var act = () => ParametroFermentacion.Crear(
            "Perfil Test",
            EstiloVino.Blanco,
            14m,
            18m,
            (decimal)delta,
            8);

        act.Should().Throw<DomainException>()
            .Which.Code.Should().Be("PERFIL_DELTA_DENSIDAD_INVALIDO");
    }

    [Theory]
    [InlineData(0)]
    [InlineData(25)]
    public void Crear_DebeLanzarDomainExceptionCuandoFrecuenciaFueraDeRango(int frecuencia)
    {
        var act = () => ParametroFermentacion.Crear(
            "Perfil Test",
            EstiloVino.Blanco,
            14m,
            18m,
            3.5m,
            frecuencia);

        act.Should().Throw<DomainException>()
            .Which.Code.Should().Be("PERFIL_FRECUENCIA_INVALIDA");
    }
}
