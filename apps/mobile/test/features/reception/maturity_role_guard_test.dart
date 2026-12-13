import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/reception/presentation/reception_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FixedAuthNotifier extends AuthNotifier {
  _FixedAuthNotifier(this._user);

  final UsuarioRow _user;

  @override
  AuthState build() => AuthState(currentUser: _user);
}

UsuarioRow _buildUser(String id, String nombre, String rol) {
  final now = DateTime.utc(2026, 12, 5);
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
  testWidgets('OPERARIO ve muestreos de madurez sin boton Autorizar cosecha', (tester) async {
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
          home: const Scaffold(body: ReceptionScreen()),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.text('Madurez'));
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }

    expect(find.text('Nuevo Muestreo de Madurez'), findsOneWidget);
    expect(find.text('PAR-SAM-01 • Tannat'), findsOneWidget);
    expect(find.text('Revocar autorización'), findsNothing);
    expect(find.text('Autorizar cosecha'), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => db.close());
    await tester.pump(const Duration(milliseconds: 50));
  });

  testWidgets('ENOLOGO_JEFE puede autorizar y revocar cosecha en Madurez', (tester) async {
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
          home: const Scaffold(body: ReceptionScreen()),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.text('Madurez'));
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }

    expect(find.text('Revocar autorización'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => db.close());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
