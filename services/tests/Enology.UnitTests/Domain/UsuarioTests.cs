using Enology.Domain.Common;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Domain;

public sealed class UsuarioTests
{
    private static readonly DateTimeOffset FixedNow = new(2026, 12, 1, 12, 0, 0, TimeSpan.Zero);

    [Fact]
    public void Crear_DebeNormalizarCorreoYConfigurarValoresPorDefecto()
    {
        var id = Guid.NewGuid();

        var usuario = Usuario.Crear(
            nombre: "  Carlos  ",
            apellido: "  Mendoza ",
            correo: "  Carlos.Mendoza@Uvairenda.BO ",
            passwordHash: "$2a$11$hashDeEjemploValido1234567890",
            rol: RolUsuario.EnologoJefe,
            requiereCambioPassword: true,
            id: id,
            nowUtc: FixedNow);

        usuario.Id.Should().Be(id);
        usuario.Nombre.Should().Be("Carlos");
        usuario.Apellido.Should().Be("Mendoza");
        usuario.NombreCompleto.Should().Be("Carlos Mendoza");
        usuario.Correo.Should().Be("carlos.mendoza@uvairenda.bo");
        usuario.Rol.Should().Be(RolUsuario.EnologoJefe);
        usuario.Estado.Should().Be(EstadoUsuario.Activo);
        usuario.RequiereCambioPassword.Should().BeTrue();
        usuario.PasswordUpdatedAtUtc.Should().BeNull();
        usuario.PuedeAutenticarse.Should().BeTrue();
        usuario.CreatedAtUtc.Should().Be(FixedNow);
        usuario.UpdatedAtUtc.Should().Be(FixedNow);
    }

    [Theory]
    [InlineData("")]
    [InlineData("   ")]
    public void Crear_DebeLanzarDomainExceptionCuandoNombreEsInvalido(string nombreInvalido)
    {
        var act = () => Usuario.Crear(
            nombreInvalido,
            "Mendoza",
            "carlos@uvairenda.bo",
            "$2a$11$hash",
            RolUsuario.Operario);

        act.Should().Throw<DomainException>()
            .Which.Code.Should().Be("USUARIO_NOMBRE_INVALIDO");
    }

    [Fact]
    public void Crear_DebeLanzarDomainExceptionCuandoApellidoExcedeLongitudMaxima()
    {
        var apellidoLargo = new string('a', Usuario.MaxApellidoLength + 1);

        var act = () => Usuario.Crear(
            "Carlos",
            apellidoLargo,
            "carlos@uvairenda.bo",
            "$2a$11$hash",
            RolUsuario.Operario);

        act.Should().Throw<DomainException>()
            .Which.Code.Should().Be("USUARIO_APELLIDO_INVALIDO");
    }

    [Theory]
    [InlineData("")]
    [InlineData("sin-arroba")]
    [InlineData("usuario@dominio")]
    [InlineData("usuario con@espacio.bo")]
    [InlineData("usuario@.dominio.bo")]
    public void Crear_DebeLanzarDomainExceptionCuandoCorreoEsInvalido(string correoInvalido)
    {
        var act = () => Usuario.Crear(
            "Carlos",
            "Mendoza",
            correoInvalido,
            "$2a$11$hash",
            RolUsuario.Operario);

        act.Should().Throw<DomainException>()
            .Which.Code.Should().Be("USUARIO_CORREO_INVALIDO");
    }

    [Fact]
    public void Crear_DebeLanzarDomainExceptionCuandoPasswordHashEsVacio()
    {
        var act = () => Usuario.Crear(
            "Carlos",
            "Mendoza",
            "carlos@uvairenda.bo",
            "   ",
            RolUsuario.Operario);

        act.Should().Throw<DomainException>()
            .Which.Code.Should().Be("USUARIO_PASSWORD_HASH_INVALIDO");
    }

    [Fact]
    public void Crear_DebeLanzarDomainExceptionCuandoRolNoEstaDefinido()
    {
        var act = () => Usuario.Crear(
            "Carlos",
            "Mendoza",
            "carlos@uvairenda.bo",
            "$2a$11$hash",
            (RolUsuario)999);

        act.Should().Throw<DomainException>()
            .Which.Code.Should().Be("USUARIO_ROL_INVALIDO");
    }

    [Fact]
    public void CambiarEstado_DebeImpedirAutenticacionCuandoEstaInactivoOBloqueado()
    {
        var usuario = Usuario.Crear(
            "Ana",
            "Vargas",
            "ana@uvairenda.bo",
            "$2a$11$hash",
            RolUsuario.Operario,
            nowUtc: FixedNow);

        var t1 = FixedNow.AddMinutes(5);
        usuario.CambiarEstado(EstadoUsuario.Inactivo, t1);
        usuario.Estado.Should().Be(EstadoUsuario.Inactivo);
        usuario.PuedeAutenticarse.Should().BeFalse();
        usuario.UpdatedAtUtc.Should().Be(t1);

        var t2 = FixedNow.AddMinutes(10);
        usuario.CambiarEstado(EstadoUsuario.Bloqueado, t2);
        usuario.Estado.Should().Be(EstadoUsuario.Bloqueado);
        usuario.PuedeAutenticarse.Should().BeFalse();

        var t3 = FixedNow.AddMinutes(15);
        usuario.CambiarEstado(EstadoUsuario.Activo, t3);
        usuario.PuedeAutenticarse.Should().BeTrue();
    }

    [Fact]
    public void SoftDelete_DebeImpedirAutenticacionInclusoSiEstadoEsActivo()
    {
        var usuario = Usuario.Crear(
            "Ana",
            "Vargas",
            "ana@uvairenda.bo",
            "$2a$11$hash",
            RolUsuario.Operario,
            nowUtc: FixedNow);

        usuario.SoftDelete(FixedNow.AddMinutes(5));

        usuario.IsDeleted.Should().BeTrue();
        usuario.PuedeAutenticarse.Should().BeFalse();
    }

    [Fact]
    public void CambiarRolYActualizarPasswordHash_DebeActualizarEstadoYTimestamps()
    {
        var usuario = Usuario.Crear(
            "Ana",
            "Vargas",
            "ana@uvairenda.bo",
            "$2a$11$oldHash",
            RolUsuario.Operario,
            requiereCambioPassword: true,
            nowUtc: FixedNow);

        var rolChangedAt = FixedNow.AddMinutes(5);
        usuario.CambiarRol(RolUsuario.EnologoJefe, rolChangedAt);
        usuario.Rol.Should().Be(RolUsuario.EnologoJefe);
        usuario.UpdatedAtUtc.Should().Be(rolChangedAt);

        var pwdChangedAt = FixedNow.AddMinutes(10);
        usuario.ActualizarPasswordHash("$2a$11$newHash", requiereCambioPassword: false, nowUtc: pwdChangedAt);
        usuario.PasswordHash.Should().Be("$2a$11$newHash");
        usuario.RequiereCambioPassword.Should().BeFalse();
        usuario.PasswordUpdatedAtUtc.Should().Be(pwdChangedAt);
        usuario.UpdatedAtUtc.Should().Be(pwdChangedAt);
    }

    [Theory]
    [InlineData(RolUsuario.Operario, "OPERARIO")]
    [InlineData(RolUsuario.EnologoJefe, "ENOLOGO_JEFE")]
    public void DomainEnumExtensions_RolUsuarioDebeHacerRoundTripExacto(RolUsuario rol, string expectedDbValue)
    {
        var dbValue = rol.ToDatabaseValue();
        dbValue.Should().Be(expectedDbValue);
        DomainEnumExtensions.ParseRolUsuario(dbValue).Should().Be(rol);
    }

    [Theory]
    [InlineData(EstadoUsuario.Activo, "ACTIVO")]
    [InlineData(EstadoUsuario.Inactivo, "INACTIVO")]
    [InlineData(EstadoUsuario.Bloqueado, "BLOQUEADO")]
    public void DomainEnumExtensions_EstadoUsuarioDebeHacerRoundTripExacto(EstadoUsuario estado, string expectedDbValue)
    {
        var dbValue = estado.ToDatabaseValue();
        dbValue.Should().Be(expectedDbValue);
        DomainEnumExtensions.ParseEstadoUsuario(dbValue).Should().Be(estado);
    }

    [Theory]
    [InlineData(SyncStatus.Pending, "PENDING")]
    [InlineData(SyncStatus.Synced, "SYNCED")]
    public void DomainEnumExtensions_SyncStatusDebeHacerRoundTripExacto(SyncStatus status, string expectedDbValue)
    {
        var dbValue = status.ToDatabaseValue();
        dbValue.Should().Be(expectedDbValue);
        DomainEnumExtensions.ParseSyncStatus(dbValue).Should().Be(status);
    }

    [Fact]
    public void DomainEnumExtensions_DebeLanzarDomainExceptionConValorDesconocido()
    {
        var actRol = () => DomainEnumExtensions.ParseRolUsuario("ADMIN");
        var actEstado = () => DomainEnumExtensions.ParseEstadoUsuario("SUSPENDIDO");
        var actSync = () => DomainEnumExtensions.ParseSyncStatus("UNKNOWN");

        actRol.Should().Throw<DomainException>().Which.Code.Should().Be("USUARIO_ROL_INVALIDO");
        actEstado.Should().Throw<DomainException>().Which.Code.Should().Be("USUARIO_ESTADO_INVALIDO");
        actSync.Should().Throw<DomainException>().Which.Code.Should().Be("ENUM_SYNC_STATUS_INVALIDO");
    }
}
