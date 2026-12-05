using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Application.Features.Identity.Users;
using Enology.Domain.Common;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Application;

public sealed class UsersHandlersTests
{
    [Fact]
    public async Task CreateUser_DebeCrearUsuarioConPasswordHasheado()
    {
        var repo = new InMemoryUsersRepository();
        var handler = new CreateUserCommandHandler(repo, new StubHasher());

        var dto = await handler.Handle(
            new CreateUserCommand("María", "Rojas", "Maria@Uvairenda.bo", "ClaveSegura123", "OPERARIO", false),
            CancellationToken.None);

        dto.Correo.Should().Be("maria@uvairenda.bo");
        dto.Rol.Should().Be("OPERARIO");
        dto.Estado.Should().Be("ACTIVO");
        repo.Items.Should().ContainSingle(u => u.PasswordHash == "hash:ClaveSegura123");
    }

    [Fact]
    public async Task CreateUser_DebeLanzarConflictCuandoCorreoYaExiste()
    {
        var existing = Usuario.Crear("Elena", "Vargas", "enologo@uvairenda.bo", "hash:x", RolUsuario.EnologoJefe);
        var repo = new InMemoryUsersRepository([existing]);
        var handler = new CreateUserCommandHandler(repo, new StubHasher());

        var act = () => handler.Handle(
            new CreateUserCommand("Otra", "Persona", "ENOLOGO@uvairenda.bo", "ClaveSegura123", "OPERARIO"),
            CancellationToken.None);

        await act.Should().ThrowAsync<ConflictException>()
            .Where(e => e.Code == "USUARIO_CORREO_DUPLICADO");
    }

    [Fact]
    public async Task UpdateUserStatus_DebeBloquearAutoDesactivacionYPermitirOtroUsuario()
    {
        var chief = Usuario.Crear("Elena", "Vargas", "enologo@uvairenda.bo", "hash:x", RolUsuario.EnologoJefe);
        var operario = Usuario.Crear("Carlos", "Méndez", "operario@uvairenda.bo", "hash:x", RolUsuario.Operario);
        var repo = new InMemoryUsersRepository([chief, operario]);
        var handler = new UpdateUserStatusCommandHandler(repo);

        var selfAct = () => handler.Handle(
            new UpdateUserStatusCommand(chief.Id, "INACTIVO", chief.Id),
            CancellationToken.None);

        await selfAct.Should().ThrowAsync<DomainException>()
            .Where(e => e.Code == "USUARIO_AUTO_DESACTIVACION");

        var updated = await handler.Handle(
            new UpdateUserStatusCommand(operario.Id, "INACTIVO", chief.Id),
            CancellationToken.None);

        updated.Estado.Should().Be("INACTIVO");
    }

    [Fact]
    public async Task UpdateUserStatus_DebeLanzarNotFoundCuandoNoExiste()
    {
        var handler = new UpdateUserStatusCommandHandler(new InMemoryUsersRepository());

        var act = () => handler.Handle(
            new UpdateUserStatusCommand(Guid.NewGuid(), "INACTIVO"),
            CancellationToken.None);

        await act.Should().ThrowAsync<NotFoundException>();
    }

    [Fact]
    public void Validators_DebenRechazarRolOPasswordInvalido()
    {
        var validator = new CreateUserCommandValidator();
        var result = validator.Validate(new CreateUserCommand("Ana", "Pérez", "invalido", "123", "ADMIN"));

        result.IsValid.Should().BeFalse();
        result.Errors.Should().HaveCountGreaterThanOrEqualTo(3);
    }

    private sealed class InMemoryUsersRepository(IEnumerable<Usuario>? seed = null) : IUsuarioRepository
    {
        public List<Usuario> Items { get; } = seed?.ToList() ?? [];

        public Task<IReadOnlyList<Usuario>> ListAsync(CancellationToken cancellationToken = default)
            => Task.FromResult<IReadOnlyList<Usuario>>(Items);

        public Task<Usuario?> GetByCorreoAsync(string correoNormalizado, CancellationToken cancellationToken = default)
            => Task.FromResult(Items.FirstOrDefault(u => u.Correo == correoNormalizado));

        public Task<Usuario?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
            => Task.FromResult(Items.FirstOrDefault(u => u.Id == id));

        public Task<bool> ExistsByCorreoAsync(string correoNormalizado, CancellationToken cancellationToken = default)
            => Task.FromResult(Items.Any(u => u.Correo == correoNormalizado));

        public Task AddAsync(Usuario usuario, CancellationToken cancellationToken = default)
        {
            Items.Add(usuario);
            return Task.CompletedTask;
        }

        public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default) => Task.FromResult(1);
    }

    private sealed class StubHasher : IPasswordHasher
    {
        public string Hash(string plainPassword) => $"hash:{plainPassword}";
        public bool Verify(string plainPassword, string passwordHash) => passwordHash == $"hash:{plainPassword}";
    }
}
