using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Application.Features.Catalogs.FermentationProfiles;
using Enology.Application.Features.Catalogs.Vessels;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Application;

public sealed class CatalogsHandlersTests
{
    [Fact]
    public async Task CreateVessel_DebeCrearYRechazarCodigoDuplicado()
    {
        var repo = new InMemoryVesselRepository();
        var handler = new CreateVesselCommandHandler(repo);

        var created = await handler.Handle(
            new CreateVesselCommand("TQ-INOX-03", "TANQUE_ACERO", "ACERO_INOX", 1, 3000m),
            CancellationToken.None);

        created.CodigoRecipiente.Should().Be("TQ-INOX-03");
        created.Estado.Should().Be("DISPONIBLE");

        var duplicateAct = () => handler.Handle(
            new CreateVesselCommand("tq-inox-03", "TANQUE_ACERO", "ACERO_INOX", 1, 3000m),
            CancellationToken.None);

        await duplicateAct.Should().ThrowAsync<ConflictException>()
            .Where(e => e.Code == "RECIPIENTE_CODIGO_DUPLICADO");
    }

    [Fact]
    public async Task CreateFermentationProfile_DebeCrearYRechazarNombreDuplicado()
    {
        var repo = new InMemoryProfileRepository();
        var handler = new CreateFermentationProfileCommandHandler(repo);

        var created = await handler.Handle(
            new CreateFermentationProfileCommand("Syrah Reserva", "TINTO_CRIANZA", 22m, 28m, 4.0m, 8),
            CancellationToken.None);

        created.NombrePerfil.Should().Be("Syrah Reserva");
        created.EstiloVino.Should().Be("TINTO_CRIANZA");

        var duplicateAct = () => handler.Handle(
            new CreateFermentationProfileCommand("syrah reserva", "TINTO_CRIANZA", 22m, 28m, 4.0m, 8),
            CancellationToken.None);

        await duplicateAct.Should().ThrowAsync<ConflictException>()
            .Where(e => e.Code == "PERFIL_NOMBRE_DUPLICADO");
    }

    [Fact]
    public void Validators_DebenValidarRangosDePerfilYRecipiente()
    {
        var profileValidator = new CreateFermentationProfileCommandValidator();
        var vesselValidator = new CreateVesselCommandValidator();

        profileValidator.Validate(
            new CreateFermentationProfileCommand("Test", "BLANCO", 20m, 18m, 0m, 30))
            .IsValid.Should().BeFalse();

        vesselValidator.Validate(
            new CreateVesselCommand("", "ENVASE_PLASTICO", "PLASTICO", 0, 0m))
            .IsValid.Should().BeFalse();
    }

    private sealed class InMemoryVesselRepository : IRecipienteRepository
    {
        private readonly List<Recipiente> _items = [];

        public Task<IReadOnlyList<Recipiente>> ListAsync(CancellationToken cancellationToken = default)
            => Task.FromResult<IReadOnlyList<Recipiente>>(_items);

        public Task<Recipiente?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
            => Task.FromResult(_items.FirstOrDefault(r => r.Id == id));

        public Task<bool> ExistsByCodigoAsync(string codigoRecipiente, CancellationToken cancellationToken = default)
            => Task.FromResult(_items.Any(r =>
                string.Equals(r.CodigoRecipiente, codigoRecipiente.Trim(), StringComparison.OrdinalIgnoreCase)));

        public Task AddAsync(Recipiente recipiente, CancellationToken cancellationToken = default)
        {
            _items.Add(recipiente);
            return Task.CompletedTask;
        }

        public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default) => Task.FromResult(1);
    }

    private sealed class InMemoryProfileRepository : IParametroFermentacionRepository
    {
        private readonly List<ParametroFermentacion> _items = [];

        public Task<IReadOnlyList<ParametroFermentacion>> ListAsync(CancellationToken cancellationToken = default)
            => Task.FromResult<IReadOnlyList<ParametroFermentacion>>(_items);

        public Task<ParametroFermentacion?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
            => Task.FromResult(_items.FirstOrDefault(p => p.Id == id));

        public Task<bool> ExistsByNombreAsync(string nombrePerfil, CancellationToken cancellationToken = default)
            => Task.FromResult(_items.Any(p =>
                string.Equals(p.NombrePerfil, nombrePerfil.Trim(), StringComparison.OrdinalIgnoreCase)));

        public Task AddAsync(ParametroFermentacion parametro, CancellationToken cancellationToken = default)
        {
            _items.Add(parametro);
            return Task.CompletedTask;
        }

        public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default) => Task.FromResult(1);
    }
}
