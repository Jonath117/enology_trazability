import 'package:enology_mobile/features/fermentation/domain/entities/fermentation_models.dart';
import 'package:enology_mobile/features/fermentation/domain/fermentation_rule_engine.dart';

abstract interface class FermentationRepository {
  Stream<List<FermentationLot>> watchActiveLots();

  Future<FermentationProfile?> getProfileById(String profileId);

  Stream<List<FermentationReading>> watchReadingsByLot(String loteVinoId);

  Stream<List<OperationalAlertItem>> watchAlertsByLot(String loteVinoId);

  Future<void> resolveAlert(String alertId);

  Future<List<GeneratedEdgeAlert>> recordMeasurement({
    required FermentationLot lot,
    required FermentationProfile profile,
    required List<FermentationReading> existingReadings,
    required String userId,
    required double temperaturaC,
    required double densidadGl,
    required bool frioActivado,
    required DateTime fechaMedicionUtc,
    String? observaciones,
  });
}
