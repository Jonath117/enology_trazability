import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeAuthNotifier extends AuthNotifier {
  @override
  AuthState build() => const AuthState();

  @override
  Future<void> login(String correo, String password) async {
    final now = DateTime.utc(2026, 12, 3);
    state = state.copyWith(
      currentUser: UsuarioRow(
        id: DemoSeedService.enologoId,
        syncStatus: 'SYNCED',
        createdAt: now,
        updatedAt: now,
        isDeleted: false,
        nombre: 'Elena',
        apellido: 'Vargas',
        correo: 'enologo@uvairenda.bo',
        passwordHash: null,
        rol: 'ENOLOGO_JEFE',
        estado: 'ACTIVO',
        requiereCambioPassword: false,
        passwordUpdatedAt: null,
      ),
      statusMessage: 'Sesión Offline-First verificada',
    );
  }
}

void main() {
  testWidgets('EnologyApp renderiza login offline y navega al panel principal', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          authProvider.overrideWith(_FakeAuthNotifier.new),
        ],
        child: const EnologyApp(),
      ),
    );

    expect(find.text('Control Enológico Uvairenda'), findsOneWidget);
    final loginBtn = find.widgetWithText(FilledButton, 'Iniciar sesión');
    expect(loginBtn, findsOneWidget);

    await tester.ensureVisible(loginBtn);
    await tester.pump();
    await tester.tap(loginBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('Bodega Uvairenda'), findsOneWidget);
    expect(find.text('Lotes Activos'), findsOneWidget);
    expect(find.text('Alertas Edge'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => db.close());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
