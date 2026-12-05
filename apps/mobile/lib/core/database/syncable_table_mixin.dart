import 'package:drift/drift.dart';

/// Restriccion CHECK comun para validar el estado de sincronizacion en SQLite.
const String syncStatusCheckConstraint =
    "CHECK (sync_status IN ('PENDING', 'SYNCED'))";

/// Mixin comun (EntidadSincronizable) que heredan las 15 tablas de negocio en SQLite (Drift WAL).
/// Garantiza simetria 1:1 con SyncableEntity y PostgreSQL 16 (ADR-003 y ADR-008).
mixin SyncableTableMixin on Table {
  TextColumn get id => text().named('id')();
  TextColumn get syncStatus => text()
      .named('sync_status')
      .withDefault(const Constant('PENDING'))();
  DateTimeColumn get createdAt => dateTime().named('created_at')();
  DateTimeColumn get updatedAt => dateTime().named('updated_at')();
  BoolColumn get isDeleted => boolean()
      .named('is_deleted')
      .withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
