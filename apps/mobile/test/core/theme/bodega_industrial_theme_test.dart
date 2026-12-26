import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/core/widgets/offline_sync_banner.dart';
import 'package:enology_mobile/core/widgets/status_chip.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/dashboard/presentation/home_shell_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _FixedAuthNotifier extends AuthNotifier {
  _FixedAuthNotifier(this._user, {this.isOfflineMode = true});

  final UsuarioRow _user;
  final bool isOfflineMode;

  @override
  AuthState build() => AuthState(
        currentUser: _user,
        isOfflineMode: isOfflineMode,
        statusMessage: 'Sesión local verificada',
      );
}

UsuarioRow _buildUser() {
  final now = DateTime.utc(2026, 12, 23);
  return UsuarioRow(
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
  );
}

void main() {
  group('Bodega Industrial Theme', () {
    test('configura paleta, elevación plana y targets táctiles de 56 dp', () {
      final theme = AppTheme.light;

      expect(theme.useMaterial3, isTrue);
      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.primary, const Color(0xFF722F37));
      expect(theme.colorScheme.surface, const Color(0xFFFAF9F6));
      expect(theme.colorScheme.error, const Color(0xFFB91C1C));
      expect(theme.colorScheme.tertiary, const Color(0xFF596B48));
      expect(theme.cardTheme.elevation, 0);

      final filledMinSize =
          theme.filledButtonTheme.style?.minimumSize?.resolve({});
      final outlinedMinSize =
          theme.outlinedButtonTheme.style?.minimumSize?.resolve({});
      expect(filledMinSize?.height, 56);
      expect(outlinedMinSize?.height, 56);

      expect(AppColors.statusOk, const Color(0xFF15803D));
      expect(AppColors.statusWarning, const Color(0xFFB45309));
      expect(AppColors.statusCritical, const Color(0xFFB91C1C));
      expect(AppColors.statusPendingSync, const Color(0xFF1D4ED8));
      expect(AppColors.statusOffline, const Color(0xFF475569));
    });
  });

  group('OfflineSyncBanner', () {
    testWidgets('muestra estado sin conexión en color #475569', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: OfflineSyncBanner(
              isOffline: true,
              isSyncing: false,
              pendingCount: 3,
            ),
          ),
        ),
      );

      expect(
        find.text('Modo sin conexión · 3 registros pendientes'),
        findsOneWidget,
      );
      final material = tester.widget<Material>(
        find
            .descendant(
              of: find.byType(OfflineSyncBanner),
              matching: find.byType(Material),
            )
            .first,
      );
      expect(material.color, const Color(0xFF475569));
    });

    testWidgets('muestra pendientes en línea en color #1D4ED8', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: OfflineSyncBanner(
              isOffline: false,
              isSyncing: false,
              pendingCount: 1,
            ),
          ),
        ),
      );

      expect(
        find.text('1 registro pendiente de sincronizar'),
        findsOneWidget,
      );
      final material = tester.widget<Material>(
        find
            .descendant(
              of: find.byType(OfflineSyncBanner),
              matching: find.byType(Material),
            )
            .first,
      );
      expect(material.color, const Color(0xFF1D4ED8));
    });

    testWidgets('muestra estado sincronizando en color #1D4ED8', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: OfflineSyncBanner(
              isOffline: false,
              isSyncing: true,
              pendingCount: 2,
            ),
          ),
        ),
      );

      expect(find.text('Sincronizando cola local...'), findsOneWidget);
      final material = tester.widget<Material>(
        find
            .descendant(
              of: find.byType(OfflineSyncBanner),
              matching: find.byType(Material),
            )
            .first,
      );
      expect(material.color, const Color(0xFF1D4ED8));
    });

    testWidgets('se colapsa cuando está online y sin pendientes',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: OfflineSyncBanner(
              isOffline: false,
              isSyncing: false,
              pendingCount: 0,
            ),
          ),
        ),
      );

      expect(tester.getSize(find.byType(OfflineSyncBanner)), Size.zero);
    });
  });

  group('StatusChip & HomeShellScreen responsive', () {
    testWidgets('StatusChip y HomeShellScreen renderizan sin overflow en 360x780',
        (tester) async {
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
              () => _FixedAuthNotifier(_buildUser(), isOfflineMode: true),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            home: const HomeShellScreen(),
          ),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 30)),
        );
        await tester.pump();
      }

      expect(find.text('Bodega Uvairenda'), findsOneWidget);
      expect(find.byType(OfflineSyncBanner), findsOneWidget);
      expect(find.byType(StatusChip), findsWidgets);
      expect(find.text('Lotes Activos'), findsOneWidget);
      expect(find.text('Alertas Edge'), findsOneWidget);
      expect(find.text('Cola Outbox'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(() => db.close());
      await tester.pump(const Duration(milliseconds: 50));
    });
  });
}
