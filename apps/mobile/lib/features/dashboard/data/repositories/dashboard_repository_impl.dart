import 'package:drift/drift.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/dashboard/domain/entities/dashboard_models.dart';
import 'package:enology_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<int> watchActiveLotsCount() {
    final query = _db.select(_db.lotesVino)
      ..where((t) => t.isDeleted.equals(false));
    return query.watch().map((rows) => rows.length);
  }

  @override
  Stream<List<ActiveAlertItem>> watchPendingAlerts() {
    final query = _db.select(_db.alertasOperativas)
      ..where((t) => t.isDeleted.equals(false) & t.atendida.equals(false))
      ..orderBy([(t) => OrderingTerm.desc(t.fechaGeneracion)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (a) => ActiveAlertItem(
                  id: a.id,
                  tipoAlerta: a.tipoAlerta,
                  severidad: a.severidad,
                  mensaje: a.mensaje,
                  accionSugerida: a.accionSugerida,
                  fechaGeneracion: a.fechaGeneracion,
                ),
              )
              .toList(),
        );
  }

  @override
  Future<void> markAlertAttended(String alertId) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      await (_db.update(_db.alertasOperativas)
            ..where((t) => t.id.equals(alertId)))
          .write(
        AlertasOperativasCompanion(
          atendida: const Value(true),
          syncStatus: const Value('PENDING'),
          updatedAt: Value(now),
        ),
      );
      await enqueueOutbox(
        _db,
        entidadNombre: 'alertas_operativas',
        entidadId: alertId,
        operacion: 'UPDATE',
        payload: {
          'id': alertId,
          'atendida': true,
          'updated_at': now.toIso8601String(),
        },
      );
    });
  }
}
