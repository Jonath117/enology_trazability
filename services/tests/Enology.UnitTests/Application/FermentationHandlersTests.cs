using Enology.Application.Common.Exceptions;
using Enology.Application.Common.Interfaces;
using Enology.Application.Features.Fermentation;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using FluentAssertions;
using Xunit;

namespace Enology.UnitTests.Application;

public sealed class FermentationHandlersTests
{
    [Fact]
    public async Task RecordFermentationReading_DebeGenerarAlertasTermicasYEstancamientoYAvisoDensidad()
    {
        var profile = ParametroFermentacion.Crear("Tinto Crianza", EstiloVino.TintoCrianza, 20m, 28m, 5.0m, 8);
        var lote = LoteVino.Crear(
            profile.Id,
            Guid.NewGuid(),
            "2Sy26",
            2026,
            "Syrah",
            EtapaEnologica.Fermentacion,
            1200m,
            1200m,
            new DateTimeOffset(2026, 12, 1, 8, 0, 0, TimeSpan.Zero));

        var baselineTime = new DateTimeOffset(2026, 12, 4, 8, 0, 0, TimeSpan.Zero);
        var baseline = MedicionFermentacion.Create(
            lote.Id,
            Guid.NewGuid(),
            baselineTime,
            24.0m,
            1060.0m,
            false);

        var fixedNow = new DateTimeOffset(2026, 12, 5, 10, 0, 0, TimeSpan.Zero);
        var timeProvider = new FixedTimeProvider(fixedNow);

        var loteRepo = new InMemoryLoteRepo([lote]);
        var profileRepo = new InMemoryPerfilRepo([profile]);
        var medicionRepo = new InMemoryMedicionRepo([baseline]);
        var alertaRepo = new InMemoryAlertaRepo(medicionRepo, loteRepo);

        var handler = new RecordFermentationReadingCommandHandler(
            loteRepo,
            profileRepo,
            medicionRepo,
            alertaRepo,
            timeProvider);

        // Temperatura > 28°C (critica) + caida densidad de solo 2 g/L en >20h (>1005 g/L -> estancamiento)
        var result = await handler.Handle(
            new RecordFermentationReadingCommand(
                lote.Id,
                Guid.NewGuid(),
                TemperaturaC: 29.8m,
                DensidadGl: 1058.0m,
                FrioActivado: true,
                FechaMedicionUtc: fixedNow),
            CancellationToken.None);

        result.DensityIncreaseWarning.Should().BeFalse();
        result.GeneratedAlerts.Should().HaveCount(2);
        result.GeneratedAlerts.Select(a => a.TipoAlerta)
            .Should().Contain(["TEMPERATURA_ALTA", "ESTANCAMIENTO_DENSIDAD"]);

        // Medición posterior con densidad mayor a 1058 debe disparar DensityIncreaseWarning
        var bumpResult = await handler.Handle(
            new RecordFermentationReadingCommand(
                lote.Id,
                Guid.NewGuid(),
                TemperaturaC: 23.0m,
                DensidadGl: 1062.0m,
                FrioActivado: false,
                FechaMedicionUtc: fixedNow.AddHours(2)),
            CancellationToken.None);

        bumpResult.DensityIncreaseWarning.Should().BeTrue();
    }

    [Fact]
    public async Task ResolveOperationalAlert_DebeMarcarAtendidaYLanzarNotFoundSiNoExiste()
    {
        var loteRepo = new InMemoryLoteRepo([]);
        var medicionRepo = new InMemoryMedicionRepo([]);
        var alertaRepo = new InMemoryAlertaRepo(medicionRepo, loteRepo);

        var alert = AlertaOperativa.CreateForFermentation(
            Guid.NewGuid(),
            TipoAlerta.TemperaturaBaja,
            SeveridadAlerta.Advertencia,
            "Temperatura baja",
            "Desactivar frío",
            DateTimeOffset.UtcNow);
        await alertaRepo.AddRangeAsync([alert]);

        var resolvedAt = new DateTimeOffset(2026, 12, 5, 12, 0, 0, TimeSpan.Zero);
        var resolveHandler = new ResolveOperationalAlertCommandHandler(
            alertaRepo,
            new FixedTimeProvider(resolvedAt));

        var dto = await resolveHandler.Handle(new ResolveOperationalAlertCommand(alert.Id), CancellationToken.None);
        dto.Atendida.Should().BeTrue();
        dto.UpdatedAt.Should().Be(resolvedAt);

        var notFound = () => resolveHandler.Handle(new ResolveOperationalAlertCommand(Guid.NewGuid()), CancellationToken.None);
        await notFound.Should().ThrowAsync<NotFoundException>();
    }

    [Fact]
    public async Task ListFermentationReadings_DebeLanzarNotFoundSiLoteNoExiste()
    {
        var handler = new ListFermentationReadingsQueryHandler(
            new InMemoryLoteRepo([]),
            new InMemoryMedicionRepo([]));

        var act = () => handler.Handle(new ListFermentationReadingsQuery(Guid.NewGuid()), CancellationToken.None);
        await act.Should().ThrowAsync<NotFoundException>();
    }

    private sealed class FixedTimeProvider(DateTimeOffset utcNow) : TimeProvider
    {
        public override DateTimeOffset GetUtcNow() => utcNow;
    }

    private sealed class InMemoryLoteRepo(IEnumerable<LoteVino> seed) : ILoteVinoRepository
    {
        private readonly List<LoteVino> _items = seed.ToList();
        public Task<bool> ExistsByCodigoYCampanaAsync(string c, int a, CancellationToken ct = default)
            => Task.FromResult(_items.Any(l => l.CodigoLote == c && l.AnioCampana == a));
        public Task<LoteVino?> GetByIdAsync(Guid id, CancellationToken ct = default)
            => Task.FromResult(_items.FirstOrDefault(l => l.Id == id));
        public Task AddAsync(LoteVino l, CancellationToken ct = default) { _items.Add(l); return Task.CompletedTask; }
    }

    private sealed class InMemoryPerfilRepo(IEnumerable<ParametroFermentacion> seed) : IParametroFermentacionRepository
    {
        private readonly List<ParametroFermentacion> _items = seed.ToList();
        public Task<IReadOnlyList<ParametroFermentacion>> ListAsync(CancellationToken ct = default) => Task.FromResult<IReadOnlyList<ParametroFermentacion>>(_items);
        public Task<ParametroFermentacion?> GetByIdAsync(Guid id, CancellationToken ct = default) => Task.FromResult(_items.FirstOrDefault(p => p.Id == id));
        public Task<bool> ExistsByNombreAsync(string n, CancellationToken ct = default) => Task.FromResult(_items.Any(p => p.NombrePerfil == n));
        public Task AddAsync(ParametroFermentacion p, CancellationToken ct = default) { _items.Add(p); return Task.CompletedTask; }
        public Task<int> SaveChangesAsync(CancellationToken ct = default) => Task.FromResult(1);
    }

    private sealed class InMemoryMedicionRepo(IEnumerable<MedicionFermentacion> seed) : IMedicionFermentacionRepository
    {
        private readonly List<MedicionFermentacion> _items = seed.ToList();
        public Task<IReadOnlyList<MedicionFermentacion>> ListByLoteAsync(Guid loteVinoId, CancellationToken ct = default)
            => Task.FromResult<IReadOnlyList<MedicionFermentacion>>(_items.Where(m => m.LoteVinoId == loteVinoId).OrderBy(m => m.FechaMedicionUtc).ToList());
        public Task<MedicionFermentacion?> Find(Guid? id) => Task.FromResult(_items.FirstOrDefault(m => m.Id == id));
        public Task AddAsync(MedicionFermentacion m, CancellationToken ct = default) { _items.Add(m); return Task.CompletedTask; }
        public Task<int> SaveChangesAsync(CancellationToken ct = default) => Task.FromResult(1);
    }

    private sealed class InMemoryAlertaRepo(InMemoryMedicionRepo medRepo, InMemoryLoteRepo loteRepo) : IAlertaOperativaRepository
    {
        private readonly List<AlertaOperativa> _items = [];

        public async Task<IReadOnlyList<OperationalAlertDto>> ListAsync(Guid? loteVinoId = null, bool? soloPendientes = null, CancellationToken cancellationToken = default)
        {
            var result = new List<OperationalAlertDto>();
            foreach (var a in _items)
            {
                if (soloPendientes == true && a.Atendida) continue;
                var med = await medRepo.Find(a.MedicionFermentacionId);
                var lote = med is null ? null : await loteRepo.GetByIdAsync(med.LoteVinoId, cancellationToken);
                if (loteVinoId.HasValue && med?.LoteVinoId != loteVinoId.Value) continue;
                result.Add(OperationalAlertDto.FromEntity(a, med?.LoteVinoId, lote?.CodigoLote));
            }
            return result;
        }

        public Task<AlertaOperativa?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
            => Task.FromResult(_items.FirstOrDefault(a => a.Id == id));

        public async Task<OperationalAlertDto?> GetDtoByIdAsync(Guid id, CancellationToken cancellationToken = default)
        {
            var all = await ListAsync(cancellationToken: cancellationToken);
            return all.FirstOrDefault(a => a.Id == id);
        }

        public Task AddRangeAsync(IEnumerable<AlertaOperativa> alerts, CancellationToken ct = default)
        {
            _items.AddRange(alerts);
            return Task.CompletedTask;
        }

        public Task<int> SaveChangesAsync(CancellationToken ct = default) => Task.FromResult(1);
    }
}
