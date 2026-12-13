import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/fermentation/presentation/fermentation_screen.dart';
import 'package:enology_mobile/features/reception/presentation/reception_screen.dart';
import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'Nueva Recepción RB 06 dialog renders without RenderFlex overflow on narrow viewport',
    (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final db = AppDatabase(NativeDatabase.memory());
      await tester.runAsync(() => DemoSeedService(db).seedIfEmpty());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: AppTheme.light,
            home: const Scaffold(body: ReceptionScreen()),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      final openBtn = find.text('Nueva Recepción RB 06');
      expect(openBtn, findsOneWidget);
      await tester.tap(openBtn);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));

      expect(find.text('Nueva Recepción (Planilla RB 06)'), findsOneWidget);
      expect(find.text('2 Cajas Plásticas (2.70 kg)'), findsOneWidget);
      expect(find.text('Balanza Tarada (Ingresa Neto)'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(() => db.close());
      await tester.pump(const Duration(milliseconds: 50));
    },
  );

  testWidgets(
    'Fermentation chart handles 25 same-day readings cleanly with horizontal scroll',
    (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final db = AppDatabase(NativeDatabase.memory());
      await tester.runAsync(() async {
        await DemoSeedService(db).seedIfEmpty();
        await db.delete(db.alertasOperativas).go();
        await (db.delete(db.medicionesFermentacion)
              ..where((t) => t.loteVinoId.equals(DemoSeedService.loteSyrahId)))
            .go();

        final baseDay = DateTime(2026, 12, 4, 6, 0).toUtc();
        for (var i = 0; i < 25; i++) {
          final ts = baseDay.add(Duration(minutes: i * 30));
          await db.into(db.medicionesFermentacion).insert(
                MedicionesFermentacionCompanion.insert(
                  id: '77777777-7777-4777-8777-${i.toString().padLeft(12, '0')}',
                  createdAt: ts,
                  updatedAt: ts,
                  loteVinoId: DemoSeedService.loteSyrahId,
                  usuarioId: DemoSeedService.enologoId,
                  fechaMedicion: ts,
                  temperaturaC: 24.0 + (i % 5),
                  densidadGl: 1090.0 - (i * 2.0),
                ),
              );
        }
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: AppTheme.light,
            home: const Scaffold(body: FermentationScreen()),
          ),
        ),
      );
      for (var i = 0; i < 10; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 30)),
        );
        await tester.pump();
        if (find.text('Historial cronológico (25 lecturas)').evaluate().isNotEmpty) {
          break;
        }
      }

      expect(
        find.text('Curva Bivariada Offline (Densidad vs. Temperatura)'),
        findsOneWidget,
      );
      expect(
        find.text('Desliza horizontalmente para ver todas las lecturas'),
        findsOneWidget,
      );
      expect(find.text('Fecha: 04/12/2026'), findsOneWidget);
      expect(find.byType(SingleChildScrollView), findsWidgets);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(() => db.close());
      await tester.pump(const Duration(milliseconds: 50));
    },
  );
}
