import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/catalogs/presentation/catalogs_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FixedAuthNotifier extends AuthNotifier {
  _FixedAuthNotifier(
    this._user, {
    this.isOfflineMode = true,
    this.viaServer = false,
  });

  final UsuarioRow _user;
  final bool isOfflineMode;
  final bool viaServer;

  @override
  AuthState build() => AuthState(
        currentUser: _user,
        isOfflineMode: isOfflineMode,
        viaServer: viaServer,
      );
}

UsuarioRow _buildUser(String id, String nombre, String rol) {
  final now = DateTime.utc(2026, 12, 4);
  return UsuarioRow(
    id: id,
    syncStatus: 'SYNCED',
    createdAt: now,
    updatedAt: now,
    isDeleted: false,
    nombre: nombre,
    apellido: 'Demo',
    correo: '$nombre@uvairenda.bo'.toLowerCase(),
    passwordHash: null,
    rol: rol,
    estado: 'ACTIVO',
    requiereCambioPassword: false,
    passwordUpdatedAt: null,
  );
}

void main() {
  testWidgets('OPERARIO ve solo lectura y no ve pestaña Usuarios ni FAB', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase(NativeDatabase.memory());
    await tester.runAsync(() => DemoSeedService(db).seedIfEmpty());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          authProvider.overrideWith(
            () => _FixedAuthNotifier(
              _buildUser(DemoSeedService.operarioId, 'Carlos', 'OPERARIO'),
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const CatalogsScreen(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Usuarios'), findsNothing);
    expect(find.text('Parcelas'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.textContaining('Vista de solo lectura'), findsOneWidget);

    await tester.tap(find.text('Parcelas'));
    for (var i = 0; i < 4; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }
    expect(find.textContaining('PAR-SAM-01'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => db.close());
    await tester.pump(const Duration(milliseconds: 50));
  });

  testWidgets('ENOLOGO_JEFE ve pestaña Usuarios, lista de usuarios y FAB', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase(NativeDatabase.memory());
    await tester.runAsync(() => DemoSeedService(db).seedIfEmpty());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          authProvider.overrideWith(
            () => _FixedAuthNotifier(
              _buildUser(DemoSeedService.enologoId, 'Elena', 'ENOLOGO_JEFE'),
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const CatalogsScreen(),
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }

    expect(find.text('Usuarios'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);

    await tester.tap(find.text('Usuarios'));
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }

    expect(find.text('Nuevo Usuario'), findsOneWidget);
    expect(find.text('Elena Vargas'), findsOneWidget);
    expect(find.text('Carlos Méndez'), findsOneWidget);

    await tester.tap(find.text('Parcelas'));
    for (var i = 0; i < 4; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }
    expect(find.text('Nueva Parcela'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => db.close());
    await tester.pump(const Duration(milliseconds: 50));
  });

  testWidgets('ENOLOGO_JEFE offline ve advertencia y diálogo Conexión requerida al intentar crear usuario', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase(NativeDatabase.memory());
    await tester.runAsync(() => DemoSeedService(db).seedIfEmpty());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          authProvider.overrideWith(
            () => _FixedAuthNotifier(
              _buildUser(DemoSeedService.enologoId, 'Elena', 'ENOLOGO_JEFE'),
              isOfflineMode: true,
              viaServer: false,
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const CatalogsScreen(),
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }

    await tester.tap(find.text('Usuarios'));
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }

    expect(find.textContaining('Modo Offline activo: crear nuevos usuarios requiere conexión'), findsOneWidget);

    await tester.tap(find.text('Nuevo Usuario'));
    await tester.pumpAndSettle();

    expect(find.text('Conexión requerida'), findsOneWidget);
    expect(find.text('Nuevo Usuario Operativo'), findsNothing);
    await tester.tap(find.text('Entendido'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => db.close());
    await tester.pump(const Duration(milliseconds: 50));
  });

  testWidgets('ENOLOGO_JEFE online abre formulario Nuevo Usuario Operativo', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = AppDatabase(NativeDatabase.memory());
    await tester.runAsync(() => DemoSeedService(db).seedIfEmpty());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          authProvider.overrideWith(
            () => _FixedAuthNotifier(
              _buildUser(DemoSeedService.enologoId, 'Elena', 'ENOLOGO_JEFE'),
              isOfflineMode: false,
              viaServer: true,
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const CatalogsScreen(),
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }

    await tester.tap(find.text('Usuarios'));
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }

    expect(find.textContaining('Modo Offline activo:'), findsNothing);

    await tester.tap(find.text('Nuevo Usuario'));
    await tester.pumpAndSettle();

    expect(find.text('Nuevo Usuario Operativo'), findsOneWidget);
    expect(find.text('Conexión requerida'), findsNothing);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => db.close());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
