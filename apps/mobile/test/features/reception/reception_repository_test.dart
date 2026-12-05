import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/reception/data/repositories/reception_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ReceptionRepositoryImpl ejecuta abrir -> pesar -> encubar con outbox completo', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await DemoSeedService(db).seedIfEmpty();
    final repo = ReceptionRepositoryImpl(db);

    final parcelas = await repo.listParcelas();
    final tannat = parcelas.firstWhere((p) => p.variedadPrincipal == 'Tannat');

    await repo.openReception(
      parcela: tannat,
      userId: DemoSeedService.enologoId,
      modoPesaje: 'BALANZA_TARADA_NETO',
      tipoContenedor: 'CAJA_ESTANDAR',
      taraReferenciaKg: 2.70,
    );

    var receptions = await repo.watchReceptions().first;
    var active = receptions.firstWhere((r) => r.estado == 'EN_PESAJE');

    await repo.addWeighing(
      activeReception: active,
      inputPesoKg: 35.0,
      unidades: 2,
      taraReferenciaKg: 2.70,
    );

    receptions = await repo.watchReceptions().first;
    active = receptions.firstWhere((r) => r.id == active.id);
    expect(active.pesoNetoTotalKg, equals(35.0));
    expect(active.cantidadUnidadesTotales, equals(2));

    final options = await repo.listEncubadoOptions();
    final vessel = options.vessels.first;
    final profile = options.profiles.first;

    await repo.closeAndEncubar(
      activeReception: active,
      vessel: vessel,
      profile: profile,
      codigoLote: '2Ta26',
      brix: 24.5,
      ph: 3.48,
      acidez: 5.9,
      mostoLitros: 23.8,
    );

    receptions = await repo.watchReceptions().first;
    final closed = receptions.firstWhere((r) => r.id == active.id);
    expect(closed.estado, equals('CERRADA'));
    expect(closed.loteVinoId, isNotNull);

    final outbox = await db.select(db.syncOutbox).get();
    expect(outbox.any((o) => o.entidadNombre == 'recepciones_uva' && o.operacion == 'CREATE'), isTrue);
    expect(outbox.any((o) => o.entidadNombre == 'recepciones_uva' && o.operacion == 'UPDATE'), isTrue);
    expect(outbox.any((o) => o.entidadNombre == 'pesadas_recepcion' && o.operacion == 'CREATE'), isTrue);
    expect(outbox.any((o) => o.entidadNombre == 'lotes_vino' && o.operacion == 'CREATE'), isTrue);
    expect(outbox.any((o) => o.entidadNombre == 'recipientes' && o.operacion == 'UPDATE'), isTrue);

    await repo.recordMaturitySample(
      parcela: tannat,
      userId: DemoSeedService.operarioId,
      brix: 23.2,
      ph: 3.44,
      acidezTotalGl: 6.2,
      estadoSanitario: 'Sano',
      autorizadoCosecha: false,
      observaciones: 'Muestreo campo',
    );

    var samples = await repo.watchMaturitySamples().first;
    final createdSample = samples.firstWhere((s) => s.observaciones == 'Muestreo campo');
    expect(createdSample.autorizadoCosecha, isFalse);

    await repo.setHarvestAuthorization(sampleId: createdSample.id, authorized: true);
    samples = await repo.watchMaturitySamples().first;
    expect(samples.firstWhere((s) => s.id == createdSample.id).autorizadoCosecha, isTrue);

    final outboxAfter = await db.select(db.syncOutbox).get();
    expect(outboxAfter.any((o) => o.entidadNombre == 'muestreos_madurez' && o.operacion == 'CREATE'), isTrue);
    expect(outboxAfter.any((o) => o.entidadNombre == 'muestreos_madurez' && o.operacion == 'UPDATE'), isTrue);

    // Al abrir una nueva recepcion con el muestreo autorizado vinculado, no se permite revocarla
    final latestAuth = await repo.getLatestAuthorizedSample(tannat.id);
    expect(latestAuth, isNotNull);
    expect(latestAuth!.id, equals(createdSample.id));

    await repo.openReception(
      parcela: tannat,
      userId: DemoSeedService.enologoId,
      modoPesaje: 'BALANZA_TARADA_NETO',
      tipoContenedor: 'CAJA_ESTANDAR',
      taraReferenciaKg: 2.70,
      muestreoMadurezId: latestAuth.id,
    );

    await expectLater(
      () => repo.setHarvestAuthorization(
        sampleId: createdSample.id,
        authorized: false,
      ),
      throwsA(isA<Exception>()),
    );
  });
}
