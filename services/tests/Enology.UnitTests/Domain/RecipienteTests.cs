using Enology.Domain.Common;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Domain;

public sealed class RecipienteTests
{
    [Fact]
    public void Crear_DebeSoportarTanqueYGrupoDeBarricas()
    {
        var tanque = Recipiente.Crear(
            codigoRecipiente: "  TQ-INOX-01  ",
            tipo: TipoRecipiente.TanqueAcero,
            materialRoble: MaterialRecipiente.AceroInox,
            cantidadUnidades: 1,
            capacidadLitros: 5000m);

        var barricas = Recipiente.Crear(
            codigoRecipiente: "BAR-RF-01",
            tipo: TipoRecipiente.GrupoBarricas,
            materialRoble: MaterialRecipiente.RobleFrances,
            cantidadUnidades: 8,
            capacidadLitros: 1800m,
            volumenOcupadoLitros: 900m,
            estado: EstadoRecipiente.Ocupado);

        tanque.CodigoRecipiente.Should().Be("TQ-INOX-01");
        tanque.Estado.Should().Be(EstadoRecipiente.Disponible);
        barricas.CantidadUnidades.Should().Be(8);
        barricas.MaterialRoble.Should().Be(MaterialRecipiente.RobleFrances);
        barricas.VolumenOcupadoLitros.Should().Be(900m);
    }

    [Theory]
    [InlineData(0, 1000, 0)]
    [InlineData(1, 0, 0)]
    [InlineData(1, 1000, -1)]
    [InlineData(1, 1000, 1001)]
    public void Crear_DebeLanzarDomainExceptionAnteInvariantesDeCapacidadYUnidades(
        int unidades,
        double capacidad,
        double ocupado)
    {
        var act = () => Recipiente.Crear(
            "TQ-TEST",
            TipoRecipiente.TanqueAcero,
            MaterialRecipiente.AceroInox,
            unidades,
            (decimal)capacidad,
            (decimal)ocupado);

        act.Should().Throw<DomainException>();
    }

    [Fact]
    public void ActualizarVolumenOcupado_DebeCambiarEstadoAutomaticamente()
    {
        var recipiente = Recipiente.Crear(
            "TQ-01",
            TipoRecipiente.TanqueAcero,
            MaterialRecipiente.AceroInox,
            1,
            2000m);

        recipiente.ActualizarVolumenOcupado(1500m);
        recipiente.Estado.Should().Be(EstadoRecipiente.Ocupado);

        recipiente.ActualizarVolumenOcupado(0m);
        recipiente.Estado.Should().Be(EstadoRecipiente.Disponible);
    }
}
