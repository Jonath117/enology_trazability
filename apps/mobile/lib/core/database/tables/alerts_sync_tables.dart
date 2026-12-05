import 'package:drift/drift.dart';

import '../syncable_table_mixin.dart';
import 'inventory_tables.dart';
import 'lotes_fermentation_tables.dart';

@DataClassName('AlertaOperativaRow')
@TableIndex(
  name: 'ix_alertas_pendientes',
  columns: {#atendida, #severidad, #fechaGeneracion},
)
@TableIndex(name: 'ix_alertas_updated_at', columns: {#updatedAt})
class AlertasOperativas extends Table with SyncableTableMixin {
  @override
  String get tableName => 'alertas_operativas';

  TextColumn get medicionFermentacionId => text()
      .named('medicion_fermentacion_id')
      .nullable()
      .references(MedicionesFermentacion, #id, onDelete: KeyAction.restrict)();
  TextColumn get loteInsumoId => text()
      .named('lote_insumo_id')
      .nullable()
      .references(LotesInsumo, #id, onDelete: KeyAction.restrict)();
  TextColumn get tipoAlerta => text().named('tipo_alerta')();
  TextColumn get severidad => text().named('severidad')();
  TextColumn get mensaje => text().named('mensaje')();
  TextColumn get accionSugerida => text().named('accion_sugerida')();
  DateTimeColumn get fechaGeneracion =>
      dateTime().named('fecha_generacion')();
  BoolColumn get atendida =>
      boolean().named('atendida').withDefault(const Constant(false))();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    "CHECK (tipo_alerta IN ('TEMPERATURA_ALTA', 'TEMPERATURA_BAJA', 'ESTANCAMIENTO_DENSIDAD', 'INSUMO_PROXIMO_VENCER', 'INSUMO_VENCIDO', 'STOCK_CRITICO'))",
    "CHECK (severidad IN ('INFO', 'ADVERTENCIA', 'CRITICA'))",
    'CHECK ((medicion_fermentacion_id IS NOT NULL) != (lote_insumo_id IS NOT NULL))',
  ];
}

/// Tabla exclusiva del cliente movil Android (ADR-005 / ADR-008) para el patron Transactional Outbox.
@DataClassName('SyncOutboxRow')
@TableIndex(
  name: 'ix_sync_outbox_estado_fecha',
  columns: {#estado, #createdAt},
)
@TableIndex(
  name: 'ix_sync_outbox_entidad',
  columns: {#entidadNombre, #entidadId},
)
class SyncOutbox extends Table {
  @override
  String get tableName => 'sync_outbox';

  TextColumn get id => text().named('id')();
  TextColumn get entidadNombre => text().named('entidad_nombre')();
  TextColumn get entidadId => text().named('entidad_id')();
  TextColumn get operacion => text().named('operacion')();
  TextColumn get payloadJson => text().named('payload_json')();
  TextColumn get estado =>
      text().named('estado').withDefault(const Constant('PENDING'))();
  IntColumn get reintentos =>
      integer().named('reintentos').withDefault(const Constant(0))();
  TextColumn get ultimoError => text().named('ultimo_error').nullable()();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get processedAt =>
      dateTime().named('processed_at').nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    "CHECK (operacion IN ('CREATE', 'UPDATE', 'DELETE'))",
    "CHECK (estado IN ('PENDING', 'IN_PROGRESS', 'SYNCED', 'FAILED'))",
    'CHECK (reintentos >= 0)',
  ];
}
