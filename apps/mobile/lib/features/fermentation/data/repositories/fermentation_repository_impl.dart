import 'package:drift/drift.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/fermentation/domain/entities/fermentation_models.dart';
import 'package:enology_mobile/features/fermentation/domain/fermentation_rule_engine.dart';
import 'package:enology_mobile/features/fermentation/domain/repositories/fermentation_repository.dart';

class FermentationRepositoryImpl implements FermentationRepository {
  FermentationRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<FermentationLot>> watchActiveLots() {
    final query = _db.select(_db.lotesVino)
      ..where((t) => t.isDeleted.equals(false))
      ..orderBy([(t) => OrderingTerm.desc(t.fechaInicio)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (r) => FermentationLot(
                  id: r.id,
                  parametroFermentacionId: r.parametroFermentacionId,
                  recipienteActualId: r.recipienteActualId,
                  codigoLote: r.codigoLote,
                  variedadUva: r.variedadUva,
                  etapaActual: r.etapaActual,
                  volumenActualLitros: r.volumenActualLitros,
                  fechaInicio: r.fechaInicio,
                ),
              )
              .toList(),
        );
  }

  @override
  Future<FermentationProfile?> getProfileById(String profileId) async {
    final row = await (_db.select(_db.parametrosFermentacion)
          ..where((t) => t.id.equals(profileId)))
        .getSingleOrNull();
    if (row == null) return null;

    return FermentationProfile(
      id: row.id,
      nombrePerfil: row.nombrePerfil,
      estiloVino: row.estiloVino,
      tempMinC: row.tempMinC,
      tempMaxC: row.tempMaxC,
      deltaDensidadMinDiaria: row.deltaDensidadMinDiaria,
      frecuenciaMedicionHoras: row.frecuenciaMedicionHoras,
    );
  }

  @override
  Stream<List<FermentationReading>> watchReadingsByLot(String loteVinoId) {
    final query = _db.select(_db.medicionesFermentacion)
      ..where((t) => t.loteVinoId.equals(loteVinoId) & t.isDeleted.equals(false))
      ..orderBy([(t) => OrderingTerm.asc(t.fechaMedicion)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (r) => FermentationReading(
                  id: r.id,
                  loteVinoId: r.loteVinoId,
                  usuarioId: r.usuarioId,
                  fechaMedicion: r.fechaMedicion,
                  temperaturaC: r.temperaturaC,
                  densidadGl: r.densidadGl,
                  frioActivado: r.frioActivado,
                  observaciones: r.observaciones,
                ),
              )
              .toList(),
        );
  }

  @override
  Stream<List<OperationalAlertItem>> watchAlertsByLot(String loteVinoId) {
    final query = _db.select(_db.alertasOperativas).join([
      innerJoin(
        _db.medicionesFermentacion,
        _db.medicionesFermentacion.id.equalsExp(
          _db.alertasOperativas.medicionFermentacionId,
        ),
      ),
      leftOuterJoin(
        _db.lotesVino,
        _db.lotesVino.id.equalsExp(_db.medicionesFermentacion.loteVinoId),
      ),
    ])
      ..where(
        _db.alertasOperativas.isDeleted.equals(false) &
            _db.medicionesFermentacion.loteVinoId.equals(loteVinoId),
      )
      ..orderBy([
        OrderingTerm.asc(_db.alertasOperativas.atendida),
        OrderingTerm.desc(_db.alertasOperativas.fechaGeneracion),
      ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        final a = row.readTable(_db.alertasOperativas);
        final m = row.readTable(_db.medicionesFermentacion);
        final l = row.readTableOrNull(_db.lotesVino);
        return OperationalAlertItem(
          id: a.id,
          medicionFermentacionId: a.medicionFermentacionId,
          loteVinoId: m.loteVinoId,
          codigoLote: l?.codigoLote,
          tipoAlerta: a.tipoAlerta,
          severidad: a.severidad,
          mensaje: a.mensaje,
          accionSugerida: a.accionSugerida,
          fechaGeneracion: a.fechaGeneracion,
          atendida: a.atendida,
        );
      }).toList();
    });
  }

  @override
  Future<void> resolveAlert(String alertId) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      final row = await (_db.select(_db.alertasOperativas)
            ..where((t) => t.id.equals(alertId)))
          .getSingleOrNull();
      if (row == null) {
        throw Exception('Alerta operativa no encontrada.');
      }
      if (row.atendida) return;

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
          'id': row.id,
          'medicion_fermentacion_id': row.medicionFermentacionId,
          'lote_insumo_id': row.loteInsumoId,
          'tipo_alerta': row.tipoAlerta,
          'severidad': row.severidad,
          'mensaje': row.mensaje,
          'accion_sugerida': row.accionSugerida,
          'fecha_generacion': row.fechaGeneracion.toUtc().toIso8601String(),
          'atendida': true,
        },
      );
    });
  }

  @override
  Future<List<GeneratedEdgeAlert>> recordMeasurement({
    required FermentationLot lot,
    required FermentationProfile profile,
    required List<FermentationReading> existingReadings,
    required String userId,
    required double temperaturaC,
    required double densidadGl,
    required bool frioActivado,
    required DateTime fechaMedicionUtc,
    String? observaciones,
  }) async {
    final now = DateTime.now().toUtc();
    final medId = uuidGenerator.v4();
    final obs = observaciones?.trim();

    final alerts = FermentationRuleEngine.evaluate(
      codigoLote: lot.codigoLote,
      temperaturaC: temperaturaC,
      densidadGl: densidadGl,
      fechaMedicion: fechaMedicionUtc,
      profile: profile,
      previousReadings: existingReadings,
    );

    await _db.transaction(() async {
      await _db.into(_db.medicionesFermentacion).insert(
            MedicionesFermentacionCompanion.insert(
              id: medId,
              createdAt: now,
              updatedAt: now,
              loteVinoId: lot.id,
              usuarioId: userId,
              fechaMedicion: fechaMedicionUtc,
              temperaturaC: temperaturaC,
              densidadGl: densidadGl,
              frioActivado: Value(frioActivado),
              observaciones: Value(obs == null || obs.isEmpty ? null : obs),
            ),
          );

      await enqueueOutbox(
        _db,
        entidadNombre: 'mediciones_fermentacion',
        entidadId: medId,
        operacion: 'CREATE',
        payload: {
          'id': medId,
          'lote_vino_id': lot.id,
          'usuario_id': userId,
          'temperatura_c': temperaturaC,
          'densidad_gl': densidadGl,
          'frio_activado': frioActivado,
          'fecha_medicion': fechaMedicionUtc.toIso8601String(),
          'observaciones': obs == null || obs.isEmpty ? null : obs,
        },
      );

      for (final a in alerts) {
        final alertId = uuidGenerator.v4();
        await _db.into(_db.alertasOperativas).insert(
              AlertasOperativasCompanion.insert(
                id: alertId,
                createdAt: now,
                updatedAt: now,
                medicionFermentacionId: Value(medId),
                tipoAlerta: a.tipoAlerta,
                severidad: a.severidad,
                mensaje: a.mensaje,
                accionSugerida: a.accionSugerida,
                fechaGeneracion: now,
              ),
            );
        await enqueueOutbox(
          _db,
          entidadNombre: 'alertas_operativas',
          entidadId: alertId,
          operacion: 'CREATE',
          payload: {
            'id': alertId,
            'medicion_fermentacion_id': medId,
            'tipo_alerta': a.tipoAlerta,
            'severidad': a.severidad,
            'mensaje': a.mensaje,
            'accion_sugerida': a.accionSugerida,
            'fecha_generacion': now.toIso8601String(),
            'atendida': false,
          },
        );
      }
    });

    return alerts;
  }
}
