import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Usuarios,
    ParametrosFermentacion,
    Recipientes,
    ProveedoresParcelas,
    MuestreosMadurez,
    LotesVino,
    RecepcionesUva,
    PesadasRecepcion,
    MedicionesFermentacion,
    TrasiegosMovimientos,
    OrdenesEmbotellado,
    InsumosCatalogo,
    LotesInsumo,
    MovimientosInventario,
    AlertasOperativas,
    SyncOutbox,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
      if (executor.dialect == SqlDialect.sqlite) {
        await customStatement('PRAGMA journal_mode = WAL;');
      }
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'enology_local.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
