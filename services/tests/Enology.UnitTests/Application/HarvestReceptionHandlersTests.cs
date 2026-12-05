using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Application.Features.HarvestReception.MaturitySamples;
using Enology.Application.Features.HarvestReception.Receptions;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Application;

public sealed class HarvestReceptionHandlersTests
{
    [Fact]
    public async Task CreateMaturitySample_DebeForzarAutorizadoFalseParaOperarioYPermitirloParaEnologo()
    {
        var parcela = ProveedorParcela.Crear("Finca Altura", "PAR-01", "Samaipata", "Tannat");
        var parcelaRepo = new InMemoryParcelaRepo([parcela]);
        var sampleRepo = new InMemorySampleRepo();
        var handler = new CreateMaturitySampleCommandHandler(sampleRepo, parcelaRepo);

        var opSample = await handler.Handle(
            new CreateMaturitySampleCommand(parcela.Id, Guid.NewGuid(), "OPERARIO", 23.5m, 3.45m, 6.0m, "Sano", true),
            CancellationToken.None);

        opSample.AutorizadoCosecha.Should().BeFalse();

        var chiefSample = await handler.Handle(
            new CreateMaturitySampleCommand(parcela.Id, Guid.NewGuid(), "ENOLOGO_JEFE", 24.0m, 3.48m, 5.9m, "Óptimo", true),
            CancellationToken.None);

        chiefSample.AutorizadoCosecha.Should().BeTrue();
    }

    [Fact]
    public async Task OpenAddWeighingAndClose_DebeCrearLoteYOcuparRecipiente()
    {
        var parcela = ProveedorParcela.Crear("Viñedo El Fuerte", "PAR-02", "Samaipata", "Syrah");
        var vessel = Recipiente.Crear("TQ-02", TipoRecipiente.TanqueAcero, MaterialRecipiente.AceroInox, 1, 5000m);
        var profile = ParametroFermentacion.Crear("Tinto Altura", EstiloVino.TintoCrianza, 22m, 28m, 4.0m, 8);

        var recepcionRepo = new InMemoryRecepcionRepo();
        var parcelaRepo = new InMemoryParcelaRepo([parcela]);
        var vesselRepo = new InMemoryRecipienteRepo([vessel]);
        var profileRepo = new InMemoryPerfilRepo([profile]);
        var loteRepo = new InMemoryLoteRepo();

        var openHandler = new OpenReceptionCommandHandler(recepcionRepo, parcelaRepo);
        var opened = await openHandler.Handle(
            new OpenReceptionCommand(parcela.Id, Guid.NewGuid(), "BALANZA_TARADA_NETO", "CAJA_ESTANDAR", 2.70m),
            CancellationToken.None);

        var weighHandler = new AddWeighingCommandHandler(recepcionRepo);
        var weighed = await weighHandler.Handle(
            new AddWeighingCommand(opened.Id, 2, 40.0m),
            CancellationToken.None);

        weighed.PesoNetoTotalKg.Should().Be(40.0m);

        var closeHandler = new CloseReceptionAndEncubarCommandHandler(
            recepcionRepo,
            vesselRepo,
            profileRepo,
            loteRepo);

        var closed = await closeHandler.Handle(
            new CloseReceptionAndEncubarCommand(opened.Id, vessel.Id, profile.Id, "2Sy26", 24.2m, 3.5m, 5.8m, 1200m),
            CancellationToken.None);

        closed.Reception.Estado.Should().Be("CERRADA");
        closed.WineLot.CodigoLote.Should().Be("2Sy26");
        vessel.Estado.Should().Be(EstadoRecipiente.Ocupado);
        vessel.VolumenOcupadoLitros.Should().Be(1200m);
    }

    [Fact]
    public async Task AuthorizeHarvest_DebeLanzarNotFoundSiNoExiste()
    {
        var handler = new AuthorizeHarvestCommandHandler(new InMemorySampleRepo(), new InMemoryRecepcionRepo());
        var act = () => handler.Handle(new AuthorizeHarvestCommand(Guid.NewGuid(), true), CancellationToken.None);
        await act.Should().ThrowAsync<NotFoundException>();
    }

    [Fact]
    public async Task AuthorizeHarvest_DebeLanzarConflictSiRevocaMuestreoConRecepcionVinculada()
    {
        var parcela = ProveedorParcela.Crear("Finca Altura", "PAR-03", "Samaipata", "Tannat");
        var sampleRepo = new InMemorySampleRepo();
        var recepcionRepo = new InMemoryRecepcionRepo();
        var handler = new AuthorizeHarvestCommandHandler(sampleRepo, recepcionRepo);

        var sample = MuestreoMadurez.Crear(
            parcela.Id,
            Guid.NewGuid(),
            DateTimeOffset.UtcNow,
            parcela.VariedadPrincipal,
            24.0m,
            3.45m,
            5.9m,
            "Sano",
            autorizadoCosecha: true);
        await sampleRepo.AddAsync(sample);

        var recepcion = RecepcionUva.Crear(
            parcela.Id,
            Guid.NewGuid(),
            parcela.VariedadPrincipal,
            ModoPesajeBalanza.BalanzaTaradaNeto,
            TipoContenedorPesaje.CajaEstandar,
            2.70m,
            muestreoMadurezId: sample.Id);
        await recepcionRepo.AddAsync(recepcion);

        var act = () => handler.Handle(new AuthorizeHarvestCommand(sample.Id, false), CancellationToken.None);
        await act.Should().ThrowAsync<ConflictException>();

        // Re-autorizar el muestreo o revocar uno sin recepciones vinculadas sí debe permitirse
        var reauth = await handler.Handle(new AuthorizeHarvestCommand(sample.Id, true), CancellationToken.None);
        reauth.AutorizadoCosecha.Should().BeTrue();
    }

    private sealed class InMemoryParcelaRepo(IEnumerable<ProveedorParcela> seed) : IProveedorParcelaRepository
    {
        private readonly List<ProveedorParcela> _items = seed.ToList();
        public Task<IReadOnlyList<ProveedorParcela>> ListAsync(CancellationToken ct = default) => Task.FromResult<IReadOnlyList<ProveedorParcela>>(_items);
        public Task<ProveedorParcela?> GetByIdAsync(Guid id, CancellationToken ct = default) => Task.FromResult(_items.FirstOrDefault(p => p.Id == id));
        public Task<bool> ExistsByCodigoAsync(string codigo, CancellationToken ct = default) => Task.FromResult(_items.Any(p => p.CodigoParcela == codigo));
        public Task AddAsync(ProveedorParcela p, CancellationToken ct = default) { _items.Add(p); return Task.CompletedTask; }
        public Task<int> SaveChangesAsync(CancellationToken ct = default) => Task.FromResult(1);
    }

    private sealed class InMemorySampleRepo : IMuestreoMadurezRepository
    {
        private readonly List<MuestreoMadurez> _items = [];
        public Task<IReadOnlyList<MuestreoMadurez>> ListAsync(Guid? parcelaId = null, CancellationToken ct = default) => Task.FromResult<IReadOnlyList<MuestreoMadurez>>(_items);
        public Task<MuestreoMadurez?> GetByIdAsync(Guid id, CancellationToken ct = default) => Task.FromResult(_items.FirstOrDefault(m => m.Id == id));
        public Task AddAsync(MuestreoMadurez m, CancellationToken ct = default) { _items.Add(m); return Task.CompletedTask; }
        public Task<int> SaveChangesAsync(CancellationToken ct = default) => Task.FromResult(1);
    }

    private sealed class InMemoryRecepcionRepo : IRecepcionUvaRepository
    {
        private readonly List<RecepcionUva> _items = [];
        public Task<IReadOnlyList<RecepcionUva>> ListAsync(CancellationToken ct = default) => Task.FromResult<IReadOnlyList<RecepcionUva>>(_items);
        public Task<RecepcionUva?> GetByIdWithPesadasAsync(Guid id, CancellationToken ct = default) => Task.FromResult(_items.FirstOrDefault(r => r.Id == id));
        public Task<int> CountByMuestreoMadurezIdAsync(Guid muestreoMadurezId, CancellationToken ct = default)
            => Task.FromResult(_items.Count(r => !r.IsDeleted && r.MuestreoMadurezId == muestreoMadurezId));
        public Task AddAsync(RecepcionUva r, CancellationToken ct = default) { _items.Add(r); return Task.CompletedTask; }
        public Task AddPesadaAsync(PesadaRecepcion p, CancellationToken ct = default) => Task.CompletedTask;
        public Task<int> SaveChangesAsync(CancellationToken ct = default) => Task.FromResult(1);
    }

    private sealed class InMemoryRecipienteRepo(IEnumerable<Recipiente> seed) : IRecipienteRepository
    {
        private readonly List<Recipiente> _items = seed.ToList();
        public Task<IReadOnlyList<Recipiente>> ListAsync(CancellationToken ct = default) => Task.FromResult<IReadOnlyList<Recipiente>>(_items);
        public Task<Recipiente?> GetByIdAsync(Guid id, CancellationToken ct = default) => Task.FromResult(_items.FirstOrDefault(r => r.Id == id));
        public Task<bool> ExistsByCodigoAsync(string codigo, CancellationToken ct = default) => Task.FromResult(_items.Any(r => r.CodigoRecipiente == codigo));
        public Task AddAsync(Recipiente r, CancellationToken ct = default) { _items.Add(r); return Task.CompletedTask; }
        public Task<int> SaveChangesAsync(CancellationToken ct = default) => Task.FromResult(1);
    }

    private sealed class InMemoryPerfilRepo(IEnumerable<ParametroFermentacion> seed) : IParametroFermentacionRepository
    {
        private readonly List<ParametroFermentacion> _items = seed.ToList();
        public Task<IReadOnlyList<ParametroFermentacion>> ListAsync(CancellationToken ct = default) => Task.FromResult<IReadOnlyList<ParametroFermentacion>>(_items);
        public Task<ParametroFermentacion?> GetByIdAsync(Guid id, CancellationToken ct = default) => Task.FromResult(_items.FirstOrDefault(p => p.Id == id));
        public Task<bool> ExistsByNombreAsync(string nombre, CancellationToken ct = default) => Task.FromResult(_items.Any(p => p.NombrePerfil == nombre));
        public Task AddAsync(ParametroFermentacion p, CancellationToken ct = default) { _items.Add(p); return Task.CompletedTask; }
        public Task<int> SaveChangesAsync(CancellationToken ct = default) => Task.FromResult(1);
    }

    private sealed class InMemoryLoteRepo : ILoteVinoRepository
    {
        private readonly List<LoteVino> _items = [];
        public Task<bool> ExistsByCodigoYCampanaAsync(string codigoLote, int anioCampana, CancellationToken ct = default)
            => Task.FromResult(_items.Any(l => l.CodigoLote == codigoLote && l.AnioCampana == anioCampana));
        public Task<LoteVino?> GetByIdAsync(Guid id, CancellationToken ct = default)
            => Task.FromResult(_items.FirstOrDefault(l => l.Id == id));
        public Task AddAsync(LoteVino l, CancellationToken ct = default) { _items.Add(l); return Task.CompletedTask; }
    }
}
