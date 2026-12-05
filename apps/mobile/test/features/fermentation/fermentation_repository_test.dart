import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/fermentation/data/repositories/fermentation_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('FermentationRepositoryImpl persiste medicion, alertas edge y outbox atomicamente', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await DemoSeedService(db).seedIfEmpty();
    final repo = FermentationRepositoryImpl(db);

    final lots = await repo.watchActiveLots().first;
    final lot = lots.single;
    final profile = (await repo.getProfileById(lot.parametroFermentacionId))!;
    final existing = await repo.watchReadingsByLot(lot.id).first;

    final alerts = await repo.recordMeasurement(
      lot: lot,
      profile: profile,
      existingReadings: existing,
      userId: DemoSeedService.enologoId,
      temperaturaC: 31.2,
      densidadGl: 1037.0,
      frioActivado: true,
      fechaMedicionUtc: DateTime.now().toUtc(),
      observaciones: 'Control test',
    );

    expect(alerts.any((a) => a.tipoAlerta == 'TEMPERATURA_ALTA'), isTrue);

    final updatedReadings = await repo.watchReadingsByLot(lot.id).first;
    expect(updatedReadings.length, equals(existing.length + 1));

    final outbox = await db.select(db.syncOutbox).get();
    expect(outbox.any((o) => o.entidadNombre == 'mediciones_fermentacion'), isTrue);
    expect(outbox.any((o) => o.entidadNombre == 'alertas_operativas'), isTrue);

    final lotAlerts = await repo.watchAlertsByLot(lot.id).first;
    final pendingAlert = lotAlerts.firstWhere((a) => !a.atendida);

    await repo.resolveAlert(pendingAlert.id);

    final updatedAlerts = await repo.watchAlertsByLot(lot.id).first;
    final resolved = updatedAlerts.firstWhere((a) => a.id == pendingAlert.id);
    expect(resolved.atendida, isTrue);

    final outboxAfter = await db.select(db.syncOutbox).get();
    expect(
      outboxAfter.any(
        (o) =>
            o.entidadNombre == 'alertas_operativas' &&
            o.entidadId == pendingAlert.id &&
            o.operacion == 'UPDATE',
      ),
      isTrue,
    );
  });
}
