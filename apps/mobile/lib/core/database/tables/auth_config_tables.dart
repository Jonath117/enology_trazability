import 'package:drift/drift.dart';

import '../syncable_table_mixin.dart';

@DataClassName('UsuarioRow')
@TableIndex(name: 'ix_usuarios_correo', columns: {#correo})
@TableIndex(name: 'ix_usuarios_updated_at', columns: {#updatedAt})
class Usuarios extends Table with SyncableTableMixin {
  @override
  String get tableName => 'usuarios';

  TextColumn get nombre => text().named('nombre')();
  TextColumn get apellido => text().named('apellido')();
  TextColumn get correo => text().named('correo').unique()();
  TextColumn get passwordHash => text().named('password_hash').nullable()();
  TextColumn get rol => text().named('rol')();
  TextColumn get estado =>
      text().named('estado').withDefault(const Constant('ACTIVO'))();
  BoolColumn get requiereCambioPassword => boolean()
      .named('requiere_cambio_password')
      .withDefault(const Constant(true))();
  DateTimeColumn get passwordUpdatedAt =>
      dateTime().named('password_updated_at').nullable()();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    "CHECK (rol IN ('OPERARIO', 'ENOLOGO_JEFE'))",
    "CHECK (estado IN ('ACTIVO', 'INACTIVO', 'BLOQUEADO'))",
  ];
}

@DataClassName('ParametroFermentacionRow')
@TableIndex(name: 'ix_param_ferm_updated_at', columns: {#updatedAt})
class ParametrosFermentacion extends Table with SyncableTableMixin {
  @override
  String get tableName => 'parametros_fermentacion';

  TextColumn get nombrePerfil => text().named('nombre_perfil').unique()();
  TextColumn get estiloVino => text().named('estilo_vino')();
  RealColumn get tempMinC => real().named('temp_min_c')();
  RealColumn get tempMaxC => real().named('temp_max_c')();
  RealColumn get deltaDensidadMinDiaria =>
      real().named('delta_densidad_min_diaria')();
  IntColumn get frecuenciaMedicionHoras =>
      integer().named('frecuencia_medicion_horas')();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    "CHECK (estilo_vino IN ('BLANCO', 'ROSADO', 'TINTO_JOVEN', 'TINTO_CRIANZA', 'ESPUMOSO', 'DULCE_NATURAL'))",
    'CHECK (temp_min_c >= 0.0 AND temp_min_c <= 45.0)',
    'CHECK (temp_max_c >= 0.0 AND temp_max_c <= 45.0)',
    'CHECK (temp_min_c < temp_max_c)',
    'CHECK (delta_densidad_min_diaria > 0)',
    'CHECK (frecuencia_medicion_horas >= 1 AND frecuencia_medicion_horas <= 24)',
  ];
}

@DataClassName('RecipienteRow')
@TableIndex(name: 'ix_recipientes_updated_at', columns: {#updatedAt})
class Recipientes extends Table with SyncableTableMixin {
  @override
  String get tableName => 'recipientes';

  TextColumn get codigoRecipiente =>
      text().named('codigo_recipiente').unique()();
  TextColumn get tipo => text().named('tipo')();
  TextColumn get materialRoble => text().named('material_roble')();
  IntColumn get cantidadUnidades =>
      integer().named('cantidad_unidades').withDefault(const Constant(1))();
  RealColumn get capacidadLitros => real().named('capacidad_litros')();
  RealColumn get volumenOcupadoLitros => real()
      .named('volumen_ocupado_litros')
      .withDefault(const Constant(0.0))();
  TextColumn get estado =>
      text().named('estado').withDefault(const Constant('DISPONIBLE'))();

  @override
  List<String> get customConstraints => [
    syncStatusCheckConstraint,
    "CHECK (tipo IN ('TANQUE_ACERO', 'GRUPO_BARRICAS', 'CUBA_HORMIGON'))",
    "CHECK (material_roble IN ('ACERO_INOX', 'ROBLE_FRANCES', 'ROBLE_AMERICANO', 'ROBLE_MIXTO'))",
    'CHECK (cantidad_unidades >= 1)',
    'CHECK (capacidad_litros > 0)',
    'CHECK (volumen_ocupado_litros >= 0 AND volumen_ocupado_litros <= capacidad_litros)',
    "CHECK (estado IN ('DISPONIBLE', 'OCUPADO', 'EN_LIMPIEZA', 'MANTENIMIENTO'))",
  ];
}
