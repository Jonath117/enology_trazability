import 'package:drift/drift.dart';

import '../syncable_table_mixin.dart';
import 'auth_config_tables.dart';

@DataClassName('LoteVinoRow')
@TableIndex(name: 'ix_lotes_vino_etapa', columns: {#etapaActual, #anioCampana})
@TableIndex(name: 'ix_lotes_vino_updated_at', columns: {#updatedAt})
class LotesVino extends Table with SyncableTableMixin {
  @override
  String get tableName => 'lotes_vino';

  TextColumn get parametroFermentacionId => text()
      .named('parametro_fermentacion_id')
      .references(ParametrosFermentacion, #id, onDelete: KeyAction.restrict)();
  TextColumn get recipienteActualId => text()
      .named('recipiente_actual_id')
      .nullable()
      .references(Recipientes, #id, onDelete: KeyAction.restrict)();
  TextColumn get codigoLote => text().named('codigo_lote')();
  IntColumn get anioCampana => integer().named('anio_campana')();
  TextColumn get variedadUva => text().named('variedad_uva')();
  TextColumn get etapaActual => text().named('etapa_actual')();
  RealColumn get rendimientoMostoLitros => real()
      .named('rendimiento_mosto_litros')
      .withDefault(const Constant(0.0))();
  RealColumn get correccionAzucarGl =>
      real().named('correccion_azucar_gl').withDefault(const Constant(0.0))();
  RealColumn get correccionAcidezGl =>
      real().named('correccion_acidez_gl').withDefault(const Constant(0.0))();
  RealColumn get volumenActualLitros =>
      real().named('volumen_actual_litros')();
  DateTimeColumn get fechaInicio => dateTime().named('fecha_inicio')();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {codigoLote, anioCampana},
  ];

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    'CHECK (anio_campana >= 2000 AND anio_campana <= 2100)',
    "CHECK (etapa_actual IN ('RECEPCION', 'PREFERMENTACION', 'FERMENTACION', 'CLARIFICACION', 'CRIANZA', 'EMBOTELLADO'))",
    'CHECK (rendimiento_mosto_litros >= 0)',
    'CHECK (correccion_azucar_gl >= 0)',
    'CHECK (correccion_acidez_gl >= 0)',
    'CHECK (volumen_actual_litros >= 0)',
  ];
}

@DataClassName('MedicionFermentacionRow')
@TableIndex(
  name: 'ix_mediciones_lote_fecha',
  columns: {#loteVinoId, #fechaMedicion},
)
@TableIndex(name: 'ix_med_ferm_updated_at', columns: {#updatedAt})
class MedicionesFermentacion extends Table with SyncableTableMixin {
  @override
  String get tableName => 'mediciones_fermentacion';

  TextColumn get loteVinoId => text()
      .named('lote_vino_id')
      .references(LotesVino, #id, onDelete: KeyAction.restrict)();
  TextColumn get usuarioId => text()
      .named('usuario_id')
      .references(Usuarios, #id, onDelete: KeyAction.restrict)();
  DateTimeColumn get fechaMedicion => dateTime().named('fecha_medicion')();
  RealColumn get temperaturaC => real().named('temperatura_c')();
  RealColumn get densidadGl => real().named('densidad_gl')();
  BoolColumn get frioActivado =>
      boolean().named('frio_activado').withDefault(const Constant(false))();
  RealColumn get phLaboratorio =>
      real().named('ph_laboratorio').nullable()();
  RealColumn get acidezTotalGl =>
      real().named('acidez_total_gl').nullable()();
  RealColumn get acidezVolatilGl =>
      real().named('acidez_volatil_gl').nullable()();
  RealColumn get azucarResidualGl =>
      real().named('azucar_residual_gl').nullable()();
  TextColumn get observaciones => text().named('observaciones').nullable()();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    'CHECK (temperatura_c >= 0.0 AND temperatura_c <= 45.0)',
    'CHECK (densidad_gl >= 985.0 AND densidad_gl <= 1150.0)',
    'CHECK (ph_laboratorio IS NULL OR (ph_laboratorio >= 2.00 AND ph_laboratorio <= 5.00))',
    'CHECK (acidez_total_gl IS NULL OR acidez_total_gl > 0)',
    'CHECK (acidez_volatil_gl IS NULL OR acidez_volatil_gl >= 0)',
    'CHECK (azucar_residual_gl IS NULL OR azucar_residual_gl >= 0)',
  ];
}

@DataClassName('TrasiegoMovimientoRow')
@TableIndex(
  name: 'ix_trasiegos_origen_fecha',
  columns: {#loteVinoOrigenId, #fechaMovimiento},
)
@TableIndex(
  name: 'ix_trasiegos_destino_fecha',
  columns: {#loteVinoDestinoId, #fechaMovimiento},
)
@TableIndex(name: 'ix_trasiegos_updated_at', columns: {#updatedAt})
class TrasiegosMovimientos extends Table with SyncableTableMixin {
  @override
  String get tableName => 'trasiegos_movimientos';

  TextColumn get loteVinoOrigenId => text()
      .named('lote_vino_origen_id')
      .references(LotesVino, #id, onDelete: KeyAction.restrict)();
  TextColumn get loteVinoDestinoId => text()
      .named('lote_vino_destino_id')
      .nullable()
      .references(LotesVino, #id, onDelete: KeyAction.restrict)();
  TextColumn get recipienteOrigenId => text()
      .named('recipiente_origen_id')
      .references(Recipientes, #id, onDelete: KeyAction.restrict)();
  TextColumn get recipienteDestinoId => text()
      .named('recipiente_destino_id')
      .references(Recipientes, #id, onDelete: KeyAction.restrict)();
  TextColumn get usuarioId => text()
      .named('usuario_id')
      .references(Usuarios, #id, onDelete: KeyAction.restrict)();
  TextColumn get tipoOperacion => text().named('tipo_operacion')();
  DateTimeColumn get fechaMovimiento =>
      dateTime().named('fecha_movimiento')();
  RealColumn get volumenTrasegadoLitros =>
      real().named('volumen_trasegado_litros')();
  RealColumn get mermaLitros =>
      real().named('merma_litros').withDefault(const Constant(0.0))();
  RealColumn get porcentajeCorte =>
      real().named('porcentaje_corte').nullable()();
  TextColumn get motivoOperacion => text().named('motivo_operacion')();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    "CHECK (tipo_operacion IN ('TRASIEGO_SIMPLE', 'CORTE_ENSAMBLAJE', 'DIVISION_LOTE'))",
    'CHECK (volumen_trasegado_litros > 0)',
    'CHECK (merma_litros >= 0)',
    'CHECK (porcentaje_corte IS NULL OR (porcentaje_corte > 0 AND porcentaje_corte <= 100))',
    "CHECK (tipo_operacion <> 'CORTE_ENSAMBLAJE' OR (lote_vino_destino_id IS NOT NULL AND lote_vino_destino_id <> lote_vino_origen_id))",
    "CHECK (tipo_operacion <> 'DIVISION_LOTE' OR (lote_vino_destino_id IS NOT NULL AND lote_vino_destino_id <> lote_vino_origen_id))",
  ];
}

@DataClassName('OrdenEmbotelladoRow')
@TableIndex(
  name: 'ix_ordenes_embotellado_lote',
  columns: {#loteVinoId, #fechaEmbotellado},
)
@TableIndex(name: 'ix_embotellado_updated_at', columns: {#updatedAt})
class OrdenesEmbotellado extends Table with SyncableTableMixin {
  @override
  String get tableName => 'ordenes_embotellado';

  TextColumn get loteVinoId => text()
      .named('lote_vino_id')
      .references(LotesVino, #id, onDelete: KeyAction.restrict)();
  TextColumn get usuarioId => text()
      .named('usuario_id')
      .references(Usuarios, #id, onDelete: KeyAction.restrict)();
  TextColumn get codigoLoteEmbotellado =>
      text().named('codigo_lote_embotellado').unique()();
  DateTimeColumn get fechaEmbotellado =>
      dateTime().named('fecha_embotellado')();
  RealColumn get volumenEnvasadoLitros =>
      real().named('volumen_envasado_litros')();
  IntColumn get botellasProducidas => integer().named('botellas_producidas')();
  IntColumn get mermaBotellas =>
      integer().named('merma_botellas').withDefault(const Constant(0))();
  IntColumn get mermaCorchos =>
      integer().named('merma_corchos').withDefault(const Constant(0))();
  RealColumn get gradoAlcoholicoFinal =>
      real().named('grado_alcoholico_final')();
  RealColumn get phFinal => real().named('ph_final')();
  RealColumn get acidezTotalFinalGl =>
      real().named('acidez_total_final_gl')();
  RealColumn get acidezVolatilFinalGl =>
      real().named('acidez_volatil_final_gl')();
  RealColumn get azucarResidualFinalGl =>
      real().named('azucar_residual_final_gl')();
  RealColumn get so2LibreFinalMgl => real().named('so2_libre_final_mgl')();
  RealColumn get so2TotalFinalMgl => real().named('so2_total_final_mgl')();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    'CHECK (volumen_envasado_litros > 0)',
    'CHECK (botellas_producidas > 0)',
    'CHECK (merma_botellas >= 0)',
    'CHECK (merma_corchos >= 0)',
    'CHECK (grado_alcoholico_final >= 5.0 AND grado_alcoholico_final <= 22.0)',
    'CHECK (ph_final >= 2.00 AND ph_final <= 5.00)',
    'CHECK (acidez_total_final_gl > 0)',
    'CHECK (acidez_volatil_final_gl >= 0)',
    'CHECK (azucar_residual_final_gl >= 0)',
    'CHECK (so2_libre_final_mgl >= 0)',
    'CHECK (so2_total_final_mgl >= 0)',
    'CHECK (so2_libre_final_mgl <= so2_total_final_mgl)',
  ];
}
