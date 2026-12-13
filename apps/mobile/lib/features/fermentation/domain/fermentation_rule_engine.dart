import 'package:enology_mobile/features/fermentation/domain/entities/fermentation_models.dart';

class GeneratedEdgeAlert {
  const GeneratedEdgeAlert({
    required this.tipoAlerta,
    required this.severidad,
    required this.mensaje,
    required this.accionSugerida,
  });

  final String tipoAlerta;
  final String severidad;
  final String mensaje;
  final String accionSugerida;
}

abstract final class FermentationRuleEngine {
  static String? validateHardConstraints({
    required double temperaturaC,
    required double densidadGl,
  }) {
    if (temperaturaC < 0.0 || temperaturaC > 45.0) {
      return 'Temperatura fuera de rango físico permitido [0.0 - 45.0 °C].';
    }
    if (densidadGl < 985.0 || densidadGl > 1150.0) {
      return 'Densidad fuera de rango enológico permitido [985.0 - 1150.0 g/L].';
    }
    return null;
  }

  static bool isDensityIncreaseWarning({
    required double newDensityGl,
    required double? previousDensityGl,
  }) {
    return previousDensityGl != null && newDensityGl > previousDensityGl;
  }

  static List<GeneratedEdgeAlert> evaluate({
    required String codigoLote,
    required double temperaturaC,
    required double densidadGl,
    required DateTime fechaMedicion,
    required FermentationProfile profile,
    required List<FermentationReading> previousReadings,
  }) {
    final alerts = <GeneratedEdgeAlert>[];

    if (temperaturaC > profile.tempMaxC) {
      alerts.add(
        GeneratedEdgeAlert(
          tipoAlerta: 'TEMPERATURA_ALTA',
          severidad: 'CRITICA',
          mensaje:
              'Lote $codigoLote alcanzó ${temperaturaC.toStringAsFixed(1)} °C (máx ${profile.tempMaxC.toStringAsFixed(1)} °C).',
          accionSugerida:
              'Activar camisa de frío (S/Frío) y evaluar remontado.',
        ),
      );
    } else if (temperaturaC < profile.tempMinC) {
      final severe = temperaturaC < (profile.tempMinC - 3.0);
      alerts.add(
        GeneratedEdgeAlert(
          tipoAlerta: 'TEMPERATURA_BAJA',
          severidad: severe ? 'CRITICA' : 'ADVERTENCIA',
          mensaje:
              'Lote $codigoLote bajó a ${temperaturaC.toStringAsFixed(1)} °C (mín ${profile.tempMinC.toStringAsFixed(1)} °C).',
          accionSugerida:
              'Desactivar frío y monitorear riesgo de parada fermentativa.',
        ),
      );
    }

    // Estancamiento: caída < delta_densidad_min_diaria en ventana >= 24h con densidad > 1005 g/L.
    if (densidadGl > 1005.0 && previousReadings.isNotEmpty) {
      final sorted = [...previousReadings]
        ..sort((a, b) => b.fechaMedicion.compareTo(a.fechaMedicion));
      final baseline = sorted.where(
        (r) => fechaMedicion.difference(r.fechaMedicion).inHours >= 20,
      );
      if (baseline.isNotEmpty) {
        final prev = baseline.first;
        final drop = prev.densidadGl - densidadGl;
        if (drop < profile.deltaDensidadMinDiaria) {
          alerts.add(
            GeneratedEdgeAlert(
              tipoAlerta: 'ESTANCAMIENTO_DENSIDAD',
              severidad: 'CRITICA',
              mensaje:
                  'Posible parada fermentativa en $codigoLote: caída Δ=${drop.toStringAsFixed(1)} g/L (< ${profile.deltaDensidadMinDiaria.toStringAsFixed(1)} g/L/día).',
              accionSugerida:
                  'Verificar temperatura, oxigenación por remontado abierto y nutrientes.',
            ),
          );
        }
      }
    }

    return alerts;
  }
}
