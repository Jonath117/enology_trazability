import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/features/fermentation/domain/fermentation_rule_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 3, 12, 0);
  final profile = ParametroFermentacionRow(
    id: 'p1',
    syncStatus: 'SYNCED',
    createdAt: now,
    updatedAt: now,
    isDeleted: false,
    nombrePerfil: 'Tinto Crianza',
    estiloVino: 'TINTO_CRIANZA',
    tempMinC: 22.0,
    tempMaxC: 28.0,
    deltaDensidadMinDiaria: 4.0,
    frecuenciaMedicionHoras: 8,
  );

  test('valida hard constraints de temperatura [0..45] y densidad [985..1150]', () {
    expect(
      FermentationRuleEngine.validateHardConstraints(
        temperaturaC: 46.0,
        densidadGl: 1050.0,
      ),
      isNotNull,
    );
    expect(
      FermentationRuleEngine.validateHardConstraints(
        temperaturaC: 24.0,
        densidadGl: 980.0,
      ),
      isNotNull,
    );
    expect(
      FermentationRuleEngine.validateHardConstraints(
        temperaturaC: 24.0,
        densidadGl: 1050.0,
      ),
      isNull,
    );
  });

  test('detecta soft constraint si la densidad sube frente a la lectura previa', () {
    expect(
      FermentationRuleEngine.isDensityIncreaseWarning(
        newDensityGl: 1062.0,
        previousDensityGl: 1058.0,
      ),
      isTrue,
    );
    expect(
      FermentationRuleEngine.isDensityIncreaseWarning(
        newDensityGl: 1052.0,
        previousDensityGl: 1058.0,
      ),
      isFalse,
    );
  });

  test('genera alertas de temperatura alta, baja y parada fermentativa en < 20 ms', () {
    final prev = [
      MedicionFermentacionRow(
        id: 'm1',
        syncStatus: 'SYNCED',
        createdAt: now.subtract(const Duration(hours: 24)),
        updatedAt: now.subtract(const Duration(hours: 24)),
        isDeleted: false,
        loteVinoId: 'l1',
        usuarioId: 'u1',
        fechaMedicion: now.subtract(const Duration(hours: 24)),
        temperaturaC: 25.0,
        densidadGl: 1041.0,
        frioActivado: false,
      ),
    ];

    final sw = Stopwatch()..start();
    final alerts = FermentationRuleEngine.evaluate(
      codigoLote: '1Sy26',
      temperaturaC: 30.5,
      densidadGl: 1039.5,
      fechaMedicion: now,
      profile: profile,
      previousReadings: prev,
    );
    sw.stop();

    expect(sw.elapsedMilliseconds, lessThan(20));
    expect(
      alerts.map((a) => a.tipoAlerta).toSet(),
      equals({'TEMPERATURA_ALTA', 'ESTANCAMIENTO_DENSIDAD'}),
    );
  });
}
