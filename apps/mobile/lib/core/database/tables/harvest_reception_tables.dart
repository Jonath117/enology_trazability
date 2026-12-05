import 'package:drift/drift.dart';

import '../syncable_table_mixin.dart';
import 'auth_config_tables.dart';
import 'lotes_fermentation_tables.dart';

@DataClassName('ProveedorParcelaRow')
@TableIndex(name: 'ix_proveedores_parcelas_updated_at', columns: {#updatedAt})
class ProveedoresParcelas extends Table with SyncableTableMixin {
  @override
  String get tableName => 'proveedores_parcelas';

  TextColumn get nombreProveedor => text().named('nombre_proveedor')();
  TextColumn get codigoParcela => text().named('codigo_parcela').unique()();
  TextColumn get ubicacionVinedo => text().named('ubicacion_vinedo')();
  TextColumn get variedadPrincipal => text().named('variedad_principal')();

  @override
  List<String> get customConstraints => [syncStatusCheckConstraint];
}

@DataClassName('MuestreoMadurezRow')
@TableIndex(
  name: 'ix_muestreos_parcela_fecha',
  columns: {#proveedorParcelaId, #fechaMuestreo},
)
@TableIndex(name: 'ix_muestreos_madurez_updated_at', columns: {#updatedAt})
class MuestreosMadurez extends Table with SyncableTableMixin {
  @override
  String get tableName => 'muestreos_madurez';

  TextColumn get proveedorParcelaId => text()
      .named('proveedor_parcela_id')
      .references(ProveedoresParcelas, #id, onDelete: KeyAction.restrict)();
  TextColumn get usuarioId => text()
      .named('usuario_id')
      .references(Usuarios, #id, onDelete: KeyAction.restrict)();
  DateTimeColumn get fechaMuestreo => dateTime().named('fecha_muestreo')();
  TextColumn get variedadUva => text().named('variedad_uva')();
  RealColumn get gradosBrix => real().named('grados_brix')();
  RealColumn get ph => real().named('ph')();
  RealColumn get acidezTotalGl => real().named('acidez_total_gl')();
  TextColumn get estadoSanitario => text().named('estado_sanitario')();
  BoolColumn get autorizadoCosecha => boolean()
      .named('autorizado_cosecha')
      .withDefault(const Constant(false))();
  TextColumn get observaciones => text().named('observaciones').nullable()();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    'CHECK (grados_brix >= 5.0 AND grados_brix <= 35.0)',
    'CHECK (ph >= 2.00 AND ph <= 5.00)',
    'CHECK (acidez_total_gl > 0)',
  ];
}

@DataClassName('RecepcionUvaRow')
@TableIndex(
  name: 'ix_recepciones_parcela_fecha',
  columns: {#proveedorParcelaId, #fechaRecepcion},
)
@TableIndex(name: 'ix_recepciones_lote_vino', columns: {#loteVinoId})
@TableIndex(name: 'ix_recepciones_uva_updated_at', columns: {#updatedAt})
class RecepcionesUva extends Table with SyncableTableMixin {
  @override
  String get tableName => 'recepciones_uva';

  TextColumn get proveedorParcelaId => text()
      .named('proveedor_parcela_id')
      .references(ProveedoresParcelas, #id, onDelete: KeyAction.restrict)();
  TextColumn get muestreoMadurezId => text()
      .named('muestreo_madurez_id')
      .nullable()
      .references(MuestreosMadurez, #id, onDelete: KeyAction.restrict)();
  TextColumn get loteVinoId => text()
      .named('lote_vino_id')
      .nullable()
      .references(LotesVino, #id, onDelete: KeyAction.restrict)();
  TextColumn get usuarioId => text()
      .named('usuario_id')
      .references(Usuarios, #id, onDelete: KeyAction.restrict)();
  DateTimeColumn get fechaRecepcion => dateTime().named('fecha_recepcion')();
  TextColumn get variedadUva => text().named('variedad_uva')();
  TextColumn get modoPesaje => text().named('modo_pesaje')();
  TextColumn get tipoContenedor => text().named('tipo_contenedor')();
  RealColumn get taraReferenciaContenedorKg => real()
      .named('tara_referencia_contenedor_kg')
      .withDefault(const Constant(0.0))();
  IntColumn get cantidadUnidadesTotales => integer()
      .named('cantidad_unidades_totales')
      .withDefault(const Constant(0))();
  RealColumn get pesoBrutoTotalKg =>
      real().named('peso_bruto_total_kg').withDefault(const Constant(0.0))();
  RealColumn get taraTotalKg =>
      real().named('tara_total_kg').withDefault(const Constant(0.0))();
  RealColumn get pesoNetoTotalKg =>
      real().named('peso_neto_total_kg').withDefault(const Constant(0.0))();
  RealColumn get brixIngreso => real().named('brix_ingreso').nullable()();
  RealColumn get phIngreso => real().named('ph_ingreso').nullable()();
  RealColumn get acidezIngresoGl => real().named('acidez_ingreso_gl').nullable()();
  TextColumn get estadoSanitario => text().named('estado_sanitario').nullable()();
  TextColumn get estado =>
      text().named('estado').withDefault(const Constant('EN_PESAJE'))();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    "CHECK (modo_pesaje IN ('BALANZA_TARADA_NETO', 'PESO_BRUTO_MENOS_TARA'))",
    "CHECK (tipo_contenedor IN ('CAJA_ESTANDAR', 'TACHO_TRASVASE', 'OTRO'))",
    'CHECK (tara_referencia_contenedor_kg >= 0)',
    'CHECK (cantidad_unidades_totales >= 0)',
    'CHECK (peso_bruto_total_kg >= 0)',
    'CHECK (tara_total_kg >= 0)',
    'CHECK (peso_neto_total_kg >= 0)',
    'CHECK (peso_bruto_total_kg >= tara_total_kg)',
    'CHECK (peso_neto_total_kg <= peso_bruto_total_kg)',
    'CHECK (brix_ingreso IS NULL OR (brix_ingreso >= 5.0 AND brix_ingreso <= 35.0))',
    'CHECK (ph_ingreso IS NULL OR (ph_ingreso >= 2.00 AND ph_ingreso <= 5.00))',
    'CHECK (acidez_ingreso_gl IS NULL OR acidez_ingreso_gl > 0)',
    "CHECK (estado <> 'CERRADA' OR (brix_ingreso IS NOT NULL AND ph_ingreso IS NOT NULL))",
    "CHECK (estado IN ('EN_PESAJE', 'CERRADA'))",
  ];
}

@DataClassName('PesadaRecepcionRow')
@TableIndex(
  name: 'ix_pesadas_recepcion_id',
  columns: {#recepcionUvaId, #numeroPesada},
)
@TableIndex(name: 'ix_pesadas_recepcion_updated_at', columns: {#updatedAt})
class PesadasRecepcion extends Table with SyncableTableMixin {
  @override
  String get tableName => 'pesadas_recepcion';

  TextColumn get recepcionUvaId => text()
      .named('recepcion_uva_id')
      .references(RecepcionesUva, #id, onDelete: KeyAction.cascade)();
  IntColumn get numeroPesada => integer().named('numero_pesada')();
  IntColumn get unidadesEnPesada => integer().named('unidades_en_pesada')();
  RealColumn get pesoBrutoKg => real().named('peso_bruto_kg')();
  RealColumn get taraAplicadaKg =>
      real().named('tara_aplicada_kg').withDefault(const Constant(0.0))();
  RealColumn get pesoNetoKg => real().named('peso_neto_kg')();
  DateTimeColumn get fechaPesada => dateTime().named('fecha_pesada')();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {recepcionUvaId, numeroPesada},
  ];

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    'CHECK (numero_pesada >= 1)',
    'CHECK (unidades_en_pesada >= 1)',
    'CHECK (peso_bruto_kg > 0)',
    'CHECK (tara_aplicada_kg >= 0)',
    'CHECK (peso_neto_kg > 0)',
    'CHECK (peso_bruto_kg > tara_aplicada_kg)',
    'CHECK (ABS(peso_neto_kg - (peso_bruto_kg - tara_aplicada_kg)) <= 0.01)',
  ];
}
