using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Application.Features.Identity.Login;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Application;

public sealed class LoginCommandHandlerTests
{
    private static readonly DateTimeOffset FixedNow = new(2026, 12, 1, 14, 0, 0, TimeSpan.Zero);

    [Theory]
    [InlineData(RolUsuario.EnologoJefe, "ENOLOGO_JEFE")]
    [InlineData(RolUsuario.Operario, "OPERARIO")]
    public async Task Handle_DebeRetornarTokenYUsuarioCanonicoCuandoCredencialesSonValidas(
        RolUsuario rol,
        string expectedRolString)
    {
        var usuario = Usuario.Crear(
            "Lucia",
            "Salazar",
            "lucia.salazar@uvairenda.bo",
            "hashed:Secret123!",
            rol,
            requiereCambioPassword: false,
            nowUtc: FixedNow);

        var handler = CreateHandler(usuario);

        var response = await handler.Handle(
            new LoginCommand("  LUCIA.SALAZAR@UVAIRENDA.BO  ", "Secret123!"),
            CancellationToken.None);

        response.AccessToken.Should().Be($"token-for-{usuario.Id}");
        response.ExpiresAtUtc.Should().Be(FixedNow.AddHours(8));
        response.User.Id.Should().Be(usuario.Id);
        response.User.Correo.Should().Be("lucia.salazar@uvairenda.bo");
        response.User.Nombre.Should().Be("Lucia");
        response.User.Apellido.Should().Be("Salazar");
        response.User.NombreCompleto.Should().Be("Lucia Salazar");
        response.User.Rol.Should().Be(expectedRolString);
        response.User.Estado.Should().Be("ACTIVO");
        response.User.RequiereCambioPassword.Should().BeFalse();
    }

    [Fact]
    public async Task Handle_DebeLanzarUnauthorizedCuandoUsuarioNoExiste()
    {
        var handler = CreateHandler(null);

        var act = () => handler.Handle(new LoginCommand("noexiste@uvairenda.bo", "Secret123!"), CancellationToken.None);

        var ex = await act.Should().ThrowAsync<UnauthorizedException>();
        ex.Which.Code.Should().Be("AUTH_INVALID_CREDENTIALS");
    }

    [Fact]
    public async Task Handle_DebeLanzarUnauthorizedCuandoPasswordEsIncorrecto()
    {
        var usuario = Usuario.Crear(
            "Lucia",
            "Salazar",
            "lucia@uvairenda.bo",
            "hashed:Secret123!",
            RolUsuario.Operario);

        var handler = CreateHandler(usuario);

        var act = () => handler.Handle(new LoginCommand("lucia@uvairenda.bo", "WrongPass!"), CancellationToken.None);

        var ex = await act.Should().ThrowAsync<UnauthorizedException>();
        ex.Which.Code.Should().Be("AUTH_INVALID_CREDENTIALS");
    }

    [Theory]
    [InlineData(EstadoUsuario.Inactivo)]
    [InlineData(EstadoUsuario.Bloqueado)]
    public async Task Handle_DebeLanzarUnauthorizedCuandoUsuarioEstaInactivoOBloqueado(EstadoUsuario estado)
    {
        var usuario = Usuario.Crear(
            "Lucia",
            "Salazar",
            "lucia@uvairenda.bo",
            "hashed:Secret123!",
            RolUsuario.Operario);
        usuario.CambiarEstado(estado);

        var handler = CreateHandler(usuario);

        var act = () => handler.Handle(new LoginCommand("lucia@uvairenda.bo", "Secret123!"), CancellationToken.None);

        var ex = await act.Should().ThrowAsync<UnauthorizedException>();
        ex.Which.Code.Should().Be("AUTH_INVALID_CREDENTIALS");
    }

    [Fact]
    public async Task Handle_DebeLanzarUnauthorizedCuandoUsuarioTieneBorradoLogico()
    {
        var usuario = Usuario.Crear(
            "Lucia",
            "Salazar",
            "lucia@uvairenda.bo",
            "hashed:Secret123!",
            RolUsuario.Operario);
        usuario.SoftDelete();

        var handler = CreateHandler(usuario);

        var act = () => handler.Handle(new LoginCommand("lucia@uvairenda.bo", "Secret123!"), CancellationToken.None);

        var ex = await act.Should().ThrowAsync<UnauthorizedException>();
        ex.Which.Code.Should().Be("AUTH_INVALID_CREDENTIALS");
    }

    [Fact]
    public void Validator_DebeAceptarPayloadValidoYRechazarInvalidos()
    {
        var validator = new LoginCommandValidator();

        validator.Validate(new LoginCommand("enologo@uvairenda.bo", "Clave123!")).IsValid.Should().BeTrue();
        validator.Validate(new LoginCommand("", "Clave123!")).IsValid.Should().BeFalse();
        validator.Validate(new LoginCommand("correo-invalido", "Clave123!")).IsValid.Should().BeFalse();
        validator.Validate(new LoginCommand("enologo@uvairenda.bo", "123")).IsValid.Should().BeFalse();
    }

    private static LoginCommandHandler CreateHandler(Usuario? storedUser)
    {
        var repo = new InMemoryUsuarioRepository(storedUser);
        var hasher = new StubPasswordHasher();
        var jwt = new StubJwtTokenGenerator();
        return new LoginCommandHandler(repo, hasher, jwt);
    }

    private sealed class InMemoryUsuarioRepository(Usuario? user) : IUsuarioRepository
    {
        public Task<IReadOnlyList<Usuario>> ListAsync(CancellationToken cancellationToken = default)
            => Task.FromResult<IReadOnlyList<Usuario>>(user is not null ? [user] : []);

        public Task<Usuario?> GetByCorreoAsync(string correoNormalizado, CancellationToken cancellationToken = default)
            => Task.FromResult(user is not null && user.Correo == correoNormalizado ? user : null);

        public Task<Usuario?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
            => Task.FromResult(user is not null && user.Id == id ? user : null);

        public Task<bool> ExistsByCorreoAsync(string correoNormalizado, CancellationToken cancellationToken = default)
            => Task.FromResult(user is not null && user.Correo == correoNormalizado);

        public Task AddAsync(Usuario usuario, CancellationToken cancellationToken = default) => Task.CompletedTask;

        public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default) => Task.FromResult(1);
    }

    private sealed class StubPasswordHasher : IPasswordHasher
    {
        public string Hash(string plainPassword) => $"hashed:{plainPassword}";

        public bool Verify(string plainPassword, string passwordHash)
            => string.Equals($"hashed:{plainPassword}", passwordHash, StringComparison.Ordinal);
    }

    private sealed class StubJwtTokenGenerator : IJwtTokenGenerator
    {
        public JwtTokenResult GenerateToken(Usuario usuario)
            => new($"token-for-{usuario.Id}", FixedNow.AddHours(8));
    }
}
