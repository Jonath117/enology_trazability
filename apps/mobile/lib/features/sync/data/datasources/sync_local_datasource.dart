import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/features/sync/domain/entities/sync_result.dart';

class PreparedOutboxChange {
  const PreparedOutboxChange({
    required this.outboxId,
    required this.entityName,
    required this.entityId,
    required this.operation,
    required this.clientUpdatedAtUtc,
    required this.payload,
  });

  final String outboxId;
  final String entityName;
  final String entityId;
  final String operation;
  final DateTime clientUpdatedAtUtc;
  final Map<String, dynamic> payload;

  Map<String, dynamic> toPushJson() => {
        'outboxId': outboxId,
        'entityName': entityName,
        'entityId': entityId,
        'operation': operation,
        'clientUpdatedAtUtc': clientUpdatedAtUtc.toUtc().toIso8601String(),
        'payload': payload,
      };
}

class SyncLocalDatasource {
  SyncLocalDatasource(this._db);

  final AppDatabase _db;

  static const _pullOrder = [
    'usuarios',
    'parametros_fermentacion',
    'recipientes',
    'proveedores_parcelas',
    'muestreos_madurez',
    'lotes_vino',
    'recepciones_uva',
    'pesadas_recepcion',
    'mediciones_fermentacion',
    'alertas_operativas',
  ];

  Stream<int> watchPendingOutboxCount() {
    final query = _db.select(_db.syncOutbox)
      ..where((t) => t.estado.isIn(const ['PENDING', 'FAILED']));
    return query.watch().map((rows) => rows.length);
  }

  Future<List<PreparedOutboxChange>> readPendingBatch({int limit = 200}) async {
    final rows = await (_db.select(_db.syncOutbox)
          ..where((t) => t.estado.isIn(const ['PENDING', 'FAILED']))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)])
          ..limit(limit))
        .get();

    final prepared = <PreparedOutboxChange>[];
    for (final row in rows) {
      final hydrated = await _hydrateCanonicalPayload(row);
      final updatedAt = _parseDate(hydrated['updated_at']) ?? row.createdAt;
      prepared.add(
        PreparedOutboxChange(
          outboxId: row.id,
          entityName: row.entidadNombre,
          entityId: row.entidadId,
          operation: row.operacion,
          clientUpdatedAtUtc: updatedAt,
          payload: hydrated,
        ),
      );
    }
    return prepared;
  }

  Future<void> markPushOutcomes({
    required List<PreparedOutboxChange> sentBatch,
    required List<String> acceptedOutboxIds,
    required List<SyncRejectedDetail> rejected,
  }) async {
    final acceptedSet = acceptedOutboxIds.toSet();
    final now = DateTime.now().toUtc();

    await _db.transaction(() async {
      for (final item in sentBatch) {
        if (acceptedSet.contains(item.outboxId)) {
          await (_db.update(_db.syncOutbox)
                ..where((t) => t.id.equals(item.outboxId)))
              .write(
            SyncOutboxCompanion(
              estado: const Value('SYNCED'),
              processedAt: Value(now),
              ultimoError: const Value(null),
            ),
          );
          await _markEntitySynced(item.entityName, item.entityId);
        }
      }

      for (final rej in rejected) {
        final existing = await (_db.select(_db.syncOutbox)
              ..where((t) => t.id.equals(rej.outboxId)))
            .getSingleOrNull();
        if (existing == null) continue;
        await (_db.update(_db.syncOutbox)
              ..where((t) => t.id.equals(rej.outboxId)))
            .write(
          SyncOutboxCompanion(
            estado: const Value('FAILED'),
            reintentos: Value(existing.reintentos + 1),
            ultimoError: Value('${rej.code}: ${rej.reason}'),
          ),
        );
      }
    });
  }

  Future<int> applyPulledEntities(Map<String, List<Map<String, dynamic>>> entities) async {
    var totalPulled = 0;

    await _db.transaction(() async {
      for (final table in _pullOrder) {
        final rows = entities[table];
        if (rows == null || rows.isEmpty) continue;
        for (final json in rows) {
          await _upsertRow(table, json);
          totalPulled++;
        }
      }
    });

    return totalPulled;
  }

  Future<Map<String, dynamic>> _hydrateCanonicalPayload(SyncOutboxRow outbox) async {
    final id = outbox.entidadId;
    Map<String, dynamic>? rowMap;

    switch (outbox.entidadNombre) {
      case 'usuarios':
        final r = await (_db.select(_db.usuarios)..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'nombre': r.nombre,
            'apellido': r.apellido,
            'correo': r.correo,
            'rol': r.rol,
            'estado': r.estado,
            'requiere_cambio_password': r.requiereCambioPassword,
          };
        }
        break;
      case 'parametros_fermentacion':
        final r = await (_db.select(_db.parametrosFermentacion)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'nombre_perfil': r.nombrePerfil,
            'estilo_vino': r.estiloVino,
            'temp_min_c': r.tempMinC,
            'temp_max_c': r.tempMaxC,
            'delta_densidad_min_diaria': r.deltaDensidadMinDiaria,
            'frecuencia_medicion_horas': r.frecuenciaMedicionHoras,
          };
        }
        break;
      case 'recipientes':
        final r = await (_db.select(_db.recipientes)..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'codigo_recipiente': r.codigoRecipiente,
            'tipo': r.tipo,
            'material_roble': r.materialRoble,
            'cantidad_unidades': r.cantidadUnidades,
            'capacidad_litros': r.capacidadLitros,
            'volumen_ocupado_litros': r.volumenOcupadoLitros,
            'estado': r.estado,
          };
        }
        break;
      case 'proveedores_parcelas':
        final r = await (_db.select(_db.proveedoresParcelas)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'nombre_proveedor': r.nombreProveedor,
            'codigo_parcela': r.codigoParcela,
            'ubicacion_vinedo': r.ubicacionVinedo,
            'variedad_principal': r.variedadPrincipal,
          };
        }
        break;
      case 'muestreos_madurez':
        final r = await (_db.select(_db.muestreosMadurez)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'proveedor_parcela_id': r.proveedorParcelaId,
            'usuario_id': r.usuarioId,
            'fecha_muestreo': r.fechaMuestreo.toUtc().toIso8601String(),
            'variedad_uva': r.variedadUva,
            'grados_brix': r.gradosBrix,
            'ph': r.ph,
            'acidez_total_gl': r.acidezTotalGl,
            'estado_sanitario': r.estadoSanitario,
            'autorizado_cosecha': r.autorizadoCosecha,
            'observaciones': r.observaciones,
          };
        }
        break;
      case 'lotes_vino':
        final r = await (_db.select(_db.lotesVino)..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'parametro_fermentacion_id': r.parametroFermentacionId,
            'recipiente_actual_id': r.recipienteActualId,
            'codigo_lote': r.codigoLote,
            'anio_campana': r.anioCampana,
            'variedad_uva': r.variedadUva,
            'etapa_actual': r.etapaActual,
            'rendimiento_mosto_litros': r.rendimientoMostoLitros,
            'correccion_azucar_gl': r.correccionAzucarGl,
            'correccion_acidez_gl': r.correccionAcidezGl,
            'volumen_actual_litros': r.volumenActualLitros,
            'fecha_inicio': r.fechaInicio.toUtc().toIso8601String(),
          };
        }
        break;
      case 'recepciones_uva':
        final r = await (_db.select(_db.recepcionesUva)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'proveedor_parcela_id': r.proveedorParcelaId,
            'muestreo_madurez_id': r.muestreoMadurezId,
            'lote_vino_id': r.loteVinoId,
            'usuario_id': r.usuarioId,
            'fecha_recepcion': r.fechaRecepcion.toUtc().toIso8601String(),
            'variedad_uva': r.variedadUva,
            'modo_pesaje': r.modoPesaje,
            'tipo_contenedor': r.tipoContenedor,
            'tara_referencia_contenedor_kg': r.taraReferenciaContenedorKg,
            'cantidad_unidades_totales': r.cantidadUnidadesTotales,
            'peso_bruto_total_kg': r.pesoBrutoTotalKg,
            'tara_total_kg': r.taraTotalKg,
            'peso_neto_total_kg': r.pesoNetoTotalKg,
            'brix_ingreso': r.brixIngreso,
            'ph_ingreso': r.phIngreso,
            'acidez_ingreso_gl': r.acidezIngresoGl,
            'estado_sanitario': r.estadoSanitario,
            'estado': r.estado,
          };
        }
        break;
      case 'pesadas_recepcion':
        final r = await (_db.select(_db.pesadasRecepcion)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'recepcion_uva_id': r.recepcionUvaId,
            'numero_pesada': r.numeroPesada,
            'unidades_en_pesada': r.unidadesEnPesada,
            'peso_bruto_kg': r.pesoBrutoKg,
            'tara_aplicada_kg': r.taraAplicadaKg,
            'peso_neto_kg': r.pesoNetoKg,
            'fecha_pesada': r.fechaPesada.toUtc().toIso8601String(),
          };
        }
        break;
      case 'mediciones_fermentacion':
        final r = await (_db.select(_db.medicionesFermentacion)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'lote_vino_id': r.loteVinoId,
            'usuario_id': r.usuarioId,
            'fecha_medicion': r.fechaMedicion.toUtc().toIso8601String(),
            'temperatura_c': r.temperaturaC,
            'densidad_gl': r.densidadGl,
            'frio_activado': r.frioActivado,
            'ph_laboratorio': r.phLaboratorio,
            'acidez_total_gl': r.acidezTotalGl,
            'acidez_volatil_gl': r.acidezVolatilGl,
            'azucar_residual_gl': r.azucarResidualGl,
            'observaciones': r.observaciones,
          };
        }
        break;
      case 'alertas_operativas':
        final r = await (_db.select(_db.alertasOperativas)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        if (r != null) {
          rowMap = {
            'id': r.id,
            'created_at': r.createdAt.toUtc().toIso8601String(),
            'updated_at': r.updatedAt.toUtc().toIso8601String(),
            'is_deleted': r.isDeleted,
            'medicion_fermentacion_id': r.medicionFermentacionId,
            'lote_insumo_id': r.loteInsumoId,
            'tipo_alerta': r.tipoAlerta,
            'severidad': r.severidad,
            'mensaje': r.mensaje,
            'accion_sugerida': r.accionSugerida,
            'fecha_generacion': r.fechaGeneracion.toUtc().toIso8601String(),
            'atendida': r.atendida,
          };
        }
        break;
    }

    if (rowMap != null) return rowMap;

    final decoded = jsonDecode(outbox.payloadJson);
    return decoded is Map<String, dynamic>
        ? decoded
        : Map<String, dynamic>.from(decoded as Map);
  }

  Future<void> _markEntitySynced(String entityName, String id) async {
    switch (entityName) {
      case 'usuarios':
        await (_db.update(_db.usuarios)..where((t) => t.id.equals(id)))
            .write(const UsuariosCompanion(syncStatus: Value('SYNCED')));
        break;
      case 'parametros_fermentacion':
        await (_db.update(_db.parametrosFermentacion)
              ..where((t) => t.id.equals(id)))
            .write(
              const ParametrosFermentacionCompanion(syncStatus: Value('SYNCED')),
            );
        break;
      case 'recipientes':
        await (_db.update(_db.recipientes)..where((t) => t.id.equals(id)))
            .write(const RecipientesCompanion(syncStatus: Value('SYNCED')));
        break;
      case 'proveedores_parcelas':
        await (_db.update(_db.proveedoresParcelas)
              ..where((t) => t.id.equals(id)))
            .write(
              const ProveedoresParcelasCompanion(syncStatus: Value('SYNCED')),
            );
        break;
      case 'muestreos_madurez':
        await (_db.update(_db.muestreosMadurez)
              ..where((t) => t.id.equals(id)))
            .write(
              const MuestreosMadurezCompanion(syncStatus: Value('SYNCED')),
            );
        break;
      case 'lotes_vino':
        await (_db.update(_db.lotesVino)..where((t) => t.id.equals(id)))
            .write(const LotesVinoCompanion(syncStatus: Value('SYNCED')));
        break;
      case 'recepciones_uva':
        await (_db.update(_db.recepcionesUva)..where((t) => t.id.equals(id)))
            .write(const RecepcionesUvaCompanion(syncStatus: Value('SYNCED')));
        break;
      case 'pesadas_recepcion':
        await (_db.update(_db.pesadasRecepcion)..where((t) => t.id.equals(id)))
            .write(const PesadasRecepcionCompanion(syncStatus: Value('SYNCED')));
        break;
      case 'mediciones_fermentacion':
        await (_db.update(_db.medicionesFermentacion)
              ..where((t) => t.id.equals(id)))
            .write(
              const MedicionesFermentacionCompanion(syncStatus: Value('SYNCED')),
            );
        break;
      case 'alertas_operativas':
        await (_db.update(_db.alertasOperativas)
              ..where((t) => t.id.equals(id)))
            .write(const AlertasOperativasCompanion(syncStatus: Value('SYNCED')));
        break;
    }
  }

  Future<void> _upsertRow(String table, Map<String, dynamic> j) async {
    final id = j['id'].toString();
    final createdAt = _parseDate(j['created_at']) ?? DateTime.now().toUtc();
    final updatedAt = _parseDate(j['updated_at']) ?? createdAt;
    final isDeleted = j['is_deleted'] as bool? ?? false;

    switch (table) {
      case 'usuarios':
        final existing = await (_db.select(_db.usuarios)
              ..where((t) => t.id.equals(id)))
            .getSingleOrNull();
        final correo = j['correo'].toString().trim().toLowerCase();
        final existingByEmail = await (_db.select(_db.usuarios)
              ..where((t) => t.correo.lower().equals(correo)))
            .getSingleOrNull();
        if (existingByEmail != null && existingByEmail.id != id) {
          // Evita abortar toda la transacción pull si existe un usuario huérfano local con el mismo correo.
          break;
        }
        await _db.into(_db.usuarios).insertOnConflictUpdate(
              UsuariosCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                nombre: j['nombre'].toString(),
                apellido: j['apellido'].toString(),
                correo: j['correo'].toString(),
                passwordHash: Value(existing?.passwordHash),
                rol: j['rol'].toString(),
                estado: Value(j['estado']?.toString() ?? 'ACTIVO'),
                requiereCambioPassword:
                    Value(j['requiere_cambio_password'] as bool? ?? false),
                passwordUpdatedAt: Value(
                  existing?.passwordUpdatedAt ??
                      _parseDate(j['password_updated_at']),
                ),
              ),
            );
        break;
      case 'parametros_fermentacion':
        await _db.into(_db.parametrosFermentacion).insertOnConflictUpdate(
              ParametrosFermentacionCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                nombrePerfil: j['nombre_perfil'].toString(),
                estiloVino: j['estilo_vino'].toString(),
                tempMinC: (j['temp_min_c'] as num).toDouble(),
                tempMaxC: (j['temp_max_c'] as num).toDouble(),
                deltaDensidadMinDiaria:
                    (j['delta_densidad_min_diaria'] as num).toDouble(),
                frecuenciaMedicionHoras:
                    (j['frecuencia_medicion_horas'] as num).toInt(),
              ),
            );
        break;
      case 'recipientes':
        await _db.into(_db.recipientes).insertOnConflictUpdate(
              RecipientesCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                codigoRecipiente: j['codigo_recipiente'].toString(),
                tipo: j['tipo'].toString(),
                materialRoble: j['material_roble'].toString(),
                cantidadUnidades:
                    Value((j['cantidad_unidades'] as num?)?.toInt() ?? 1),
                capacidadLitros: (j['capacidad_litros'] as num).toDouble(),
                volumenOcupadoLitros: Value(
                  (j['volumen_ocupado_litros'] as num?)?.toDouble() ?? 0.0,
                ),
                estado: Value(j['estado']?.toString() ?? 'DISPONIBLE'),
              ),
            );
        break;
      case 'proveedores_parcelas':
        await _db.into(_db.proveedoresParcelas).insertOnConflictUpdate(
              ProveedoresParcelasCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                nombreProveedor: j['nombre_proveedor'].toString(),
                codigoParcela: j['codigo_parcela'].toString(),
                ubicacionVinedo: j['ubicacion_vinedo'].toString(),
                variedadPrincipal: j['variedad_principal'].toString(),
              ),
            );
        break;
      case 'muestreos_madurez':
        await _db.into(_db.muestreosMadurez).insertOnConflictUpdate(
              MuestreosMadurezCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                proveedorParcelaId: j['proveedor_parcela_id'].toString(),
                usuarioId: j['usuario_id'].toString(),
                fechaMuestreo: _parseDate(j['fecha_muestreo']) ?? createdAt,
                variedadUva: j['variedad_uva'].toString(),
                gradosBrix: (j['grados_brix'] as num).toDouble(),
                ph: (j['ph'] as num).toDouble(),
                acidezTotalGl: (j['acidez_total_gl'] as num).toDouble(),
                estadoSanitario: j['estado_sanitario'].toString(),
                autorizadoCosecha:
                    Value(j['autorizado_cosecha'] as bool? ?? false),
                observaciones: Value(j['observaciones']?.toString()),
              ),
            );
        break;
      case 'lotes_vino':
        await _db.into(_db.lotesVino).insertOnConflictUpdate(
              LotesVinoCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                parametroFermentacionId:
                    j['parametro_fermentacion_id'].toString(),
                recipienteActualId: Value(j['recipiente_actual_id']?.toString()),
                codigoLote: j['codigo_lote'].toString(),
                anioCampana: (j['anio_campana'] as num).toInt(),
                variedadUva: j['variedad_uva'].toString(),
                etapaActual: j['etapa_actual'].toString(),
                rendimientoMostoLitros: Value(
                  (j['rendimiento_mosto_litros'] as num?)?.toDouble() ?? 0.0,
                ),
                correccionAzucarGl: Value(
                  (j['correccion_azucar_gl'] as num?)?.toDouble() ?? 0.0,
                ),
                correccionAcidezGl: Value(
                  (j['correccion_acidez_gl'] as num?)?.toDouble() ?? 0.0,
                ),
                volumenActualLitros:
                    (j['volumen_actual_litros'] as num).toDouble(),
                fechaInicio: _parseDate(j['fecha_inicio']) ?? createdAt,
              ),
            );
        break;
      case 'recepciones_uva':
        await _db.into(_db.recepcionesUva).insertOnConflictUpdate(
              RecepcionesUvaCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                proveedorParcelaId: j['proveedor_parcela_id'].toString(),
                muestreoMadurezId: Value(j['muestreo_madurez_id']?.toString()),
                loteVinoId: Value(j['lote_vino_id']?.toString()),
                usuarioId: j['usuario_id'].toString(),
                fechaRecepcion: _parseDate(j['fecha_recepcion']) ?? createdAt,
                variedadUva: j['variedad_uva'].toString(),
                modoPesaje: j['modo_pesaje'].toString(),
                tipoContenedor: j['tipo_contenedor'].toString(),
                taraReferenciaContenedorKg: Value(
                  (j['tara_referencia_contenedor_kg'] as num?)?.toDouble() ??
                      0.0,
                ),
                cantidadUnidadesTotales: Value(
                  (j['cantidad_unidades_totales'] as num?)?.toInt() ?? 0,
                ),
                pesoBrutoTotalKg: Value(
                  (j['peso_bruto_total_kg'] as num?)?.toDouble() ?? 0.0,
                ),
                taraTotalKg:
                    Value((j['tara_total_kg'] as num?)?.toDouble() ?? 0.0),
                pesoNetoTotalKg: Value(
                  (j['peso_neto_total_kg'] as num?)?.toDouble() ?? 0.0,
                ),
                brixIngreso: Value((j['brix_ingreso'] as num?)?.toDouble()),
                phIngreso: Value((j['ph_ingreso'] as num?)?.toDouble()),
                acidezIngresoGl:
                    Value((j['acidez_ingreso_gl'] as num?)?.toDouble()),
                estadoSanitario: Value(j['estado_sanitario']?.toString()),
                estado: Value(j['estado']?.toString() ?? 'EN_PESAJE'),
              ),
            );
        break;
      case 'pesadas_recepcion':
        await _db.into(_db.pesadasRecepcion).insertOnConflictUpdate(
              PesadasRecepcionCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                recepcionUvaId: j['recepcion_uva_id'].toString(),
                numeroPesada: (j['numero_pesada'] as num).toInt(),
                unidadesEnPesada: (j['unidades_en_pesada'] as num).toInt(),
                pesoBrutoKg: (j['peso_bruto_kg'] as num).toDouble(),
                taraAplicadaKg:
                    Value((j['tara_aplicada_kg'] as num?)?.toDouble() ?? 0.0),
                pesoNetoKg: (j['peso_neto_kg'] as num).toDouble(),
                fechaPesada: _parseDate(j['fecha_pesada']) ?? createdAt,
              ),
            );
        break;
      case 'mediciones_fermentacion':
        await _db.into(_db.medicionesFermentacion).insertOnConflictUpdate(
              MedicionesFermentacionCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                loteVinoId: j['lote_vino_id'].toString(),
                usuarioId: j['usuario_id'].toString(),
                fechaMedicion: _parseDate(j['fecha_medicion']) ?? createdAt,
                temperaturaC: (j['temperatura_c'] as num).toDouble(),
                densidadGl: (j['densidad_gl'] as num).toDouble(),
                frioActivado: Value(j['frio_activado'] as bool? ?? false),
                phLaboratorio: Value((j['ph_laboratorio'] as num?)?.toDouble()),
                acidezTotalGl:
                    Value((j['acidez_total_gl'] as num?)?.toDouble()),
                acidezVolatilGl:
                    Value((j['acidez_volatil_gl'] as num?)?.toDouble()),
                azucarResidualGl:
                    Value((j['azucar_residual_gl'] as num?)?.toDouble()),
                observaciones: Value(j['observaciones']?.toString()),
              ),
            );
        break;
      case 'alertas_operativas':
        await _db.into(_db.alertasOperativas).insertOnConflictUpdate(
              AlertasOperativasCompanion.insert(
                id: id,
                syncStatus: const Value('SYNCED'),
                createdAt: createdAt,
                updatedAt: updatedAt,
                isDeleted: Value(isDeleted),
                medicionFermentacionId:
                    Value(j['medicion_fermentacion_id']?.toString()),
                loteInsumoId: Value(j['lote_insumo_id']?.toString()),
                tipoAlerta: j['tipo_alerta'].toString(),
                severidad: j['severidad'].toString(),
                mensaje: j['mensaje'].toString(),
                accionSugerida: j['accion_sugerida'].toString(),
                fechaGeneracion: _parseDate(j['fecha_generacion']) ?? createdAt,
                atendida: Value(j['atendida'] as bool? ?? false),
              ),
            );
        break;
    }
  }

  static DateTime? _parseDate(Object? value) {
    if (value == null) return null;
    if (value is DateTime) return value.toUtc();
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value)?.toUtc();
    }
    return null;
  }
}
