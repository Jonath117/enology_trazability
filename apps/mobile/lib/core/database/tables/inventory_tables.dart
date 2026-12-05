import 'package:drift/drift.dart';

import '../syncable_table_mixin.dart';
import 'auth_config_tables.dart';
import 'lotes_fermentation_tables.dart';

@DataClassName('InsumoCatalogoRow')
@TableIndex(name: 'ix_insumos_catalogo_updated_at', columns: {#updatedAt})
class InsumosCatalogo extends Table with SyncableTableMixin {
  @override
  String get tableName => 'insumos_catalogo';

  TextColumn get nombreInsumo => text().named('nombre_insumo').unique()();
  TextColumn get categoria => text().named('categoria')();
  TextColumn get unidadBase => text().named('unidad_base')();
  RealColumn get stockMinimoAlerta =>
      real().named('stock_minimo_alerta').withDefault(const Constant(0.0))();
  // Saldo negativo transitorio permitido por conciliacion offline FEFO (ADR-008)
  RealColumn get saldoActualCalculado =>
      real().named('saldo_actual_calculado').withDefault(const Constant(0.0))();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    "CHECK (categoria IN ('ADITIVO_QUIMICO', 'MATERIAL_SECO'))",
    "CHECK (unidad_base IN ('G', 'ML', 'UNIDAD'))",
    'CHECK (stock_minimo_alerta >= 0)',
  ];
}

@DataClassName('LoteInsumoRow')
@TableIndex(
  name: 'ix_lotes_insumo_fefo',
  columns: {#insumoCatalogoId, #fechaVencimiento},
)
@TableIndex(name: 'ix_lotes_insumo_updated_at', columns: {#updatedAt})
class LotesInsumo extends Table with SyncableTableMixin {
  @override
  String get tableName => 'lotes_insumo';

  TextColumn get insumoCatalogoId => text()
      .named('insumo_catalogo_id')
      .references(InsumosCatalogo, #id, onDelete: KeyAction.restrict)();
  TextColumn get codigoLoteProveedor =>
      text().named('codigo_lote_proveedor')();
  DateTimeColumn get fechaIngreso => dateTime().named('fecha_ingreso')();
  DateTimeColumn get fechaVencimiento =>
      dateTime().named('fecha_vencimiento').nullable()();
  RealColumn get cantidadInicial => real().named('cantidad_inicial')();
  // Saldo negativo transitorio permitido en operaciones offline (ADR-008)
  RealColumn get cantidadDisponible => real().named('cantidad_disponible')();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {insumoCatalogoId, codigoLoteProveedor},
  ];

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    'CHECK (cantidad_inicial > 0)',
  ];
}

@DataClassName('MovimientoInventarioRow')
@TableIndex(
  name: 'ix_mov_inv_lote_insumo_fecha',
  columns: {#loteInsumoId, #fechaMovimiento},
)
@TableIndex(name: 'ix_mov_inv_lote_vino', columns: {#loteVinoId})
@TableIndex(name: 'ix_mov_inv_orden_embotellado', columns: {#ordenEmbotelladoId})
@TableIndex(
  name: 'ix_mov_inv_pendiente_conciliacion',
  columns: {#pendienteConciliacion, #fechaMovimiento},
)
@TableIndex(name: 'ix_mov_inv_updated_at', columns: {#updatedAt})
class MovimientosInventario extends Table with SyncableTableMixin {
  @override
  String get tableName => 'movimientos_inventario';

  TextColumn get loteInsumoId => text()
      .named('lote_insumo_id')
      .references(LotesInsumo, #id, onDelete: KeyAction.restrict)();
  TextColumn get loteVinoId => text()
      .named('lote_vino_id')
      .nullable()
      .references(LotesVino, #id, onDelete: KeyAction.restrict)();
  TextColumn get ordenEmbotelladoId => text()
      .named('orden_embotellado_id')
      .nullable()
      .references(OrdenesEmbotellado, #id, onDelete: KeyAction.restrict)();
  TextColumn get usuarioId => text()
      .named('usuario_id')
      .references(Usuarios, #id, onDelete: KeyAction.restrict)();
  DateTimeColumn get fechaMovimiento =>
      dateTime().named('fecha_movimiento')();
  TextColumn get tipoMovimiento => text().named('tipo_movimiento')();
  TextColumn get etapaAplicacion =>
      text().named('etapa_aplicacion').nullable()();
  RealColumn get cantidadDelta => real().named('cantidad_delta')();
  BoolColumn get pendienteConciliacion => boolean()
      .named('pendiente_conciliacion')
      .withDefault(const Constant(false))();
  TextColumn get motivoObservacion =>
      text().named('motivo_observacion').nullable()();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    "CHECK (tipo_movimiento IN ('ENTRADA_COMPRA', 'SALIDA_DOSIFICACION', 'SALIDA_EMBOTELLADO', 'AJUSTE_CONCILIACION', 'BAJA_MERMA', 'BAJA_CADUCIDAD'))",
    "CHECK (etapa_aplicacion IS NULL OR etapa_aplicacion IN ('RECEPCION', 'PREFERMENTACION', 'FERMENTACION', 'CLARIFICACION', 'CRIANZA', 'EMBOTELLADO'))",
    'CHECK (cantidad_delta <> 0)',
    "CHECK (tipo_movimiento <> 'SALIDA_EMBOTELLADO' OR orden_embotellado_id IS NOT NULL)",
    "CHECK (tipo_movimiento <> 'SALIDA_DOSIFICACION' OR lote_vino_id IS NOT NULL)",
  ];
}
