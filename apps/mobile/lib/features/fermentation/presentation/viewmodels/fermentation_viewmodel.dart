import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/fermentation/data/repositories/fermentation_repository_impl.dart';
import 'package:enology_mobile/features/fermentation/domain/entities/fermentation_models.dart';
import 'package:enology_mobile/features/fermentation/domain/fermentation_rule_engine.dart';
import 'package:enology_mobile/features/fermentation/domain/repositories/fermentation_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final fermentationRepositoryProvider = Provider<FermentationRepository>((ref) {
  return FermentationRepositoryImpl(ref.watch(appDatabaseProvider));
});

final fermentationLotsProvider = StreamProvider<List<FermentationLot>>((ref) {
  return ref.watch(fermentationRepositoryProvider).watchActiveLots();
});

final fermentationProfileProvider =
    FutureProvider.family<FermentationProfile?, String>((ref, profileId) {
  return ref.watch(fermentationRepositoryProvider).getProfileById(profileId);
});

final fermentationReadingsProvider =
    StreamProvider.family<List<FermentationReading>, String>((ref, lotId) {
  return ref.watch(fermentationRepositoryProvider).watchReadingsByLot(lotId);
});

final fermentationAlertsProvider =
    StreamProvider.family<List<OperationalAlertItem>, String>((ref, lotId) {
  return ref.watch(fermentationRepositoryProvider).watchAlertsByLot(lotId);
});

class FermentationViewState {
  const FermentationViewState({
    this.isSaving = false,
    this.formError,
    this.lastTriggeredAlerts = const [],
  });

  final bool isSaving;
  final String? formError;
  final List<GeneratedEdgeAlert> lastTriggeredAlerts;

  FermentationViewState copyWith({
    bool? isSaving,
    String? formError,
    bool clearError = false,
    List<GeneratedEdgeAlert>? lastTriggeredAlerts,
  }) {
    return FermentationViewState(
      isSaving: isSaving ?? this.isSaving,
      formError: clearError ? null : (formError ?? this.formError),
      lastTriggeredAlerts: lastTriggeredAlerts ?? this.lastTriggeredAlerts,
    );
  }
}

final fermentationViewModelProvider =
    NotifierProvider<FermentationViewModel, FermentationViewState>(
  FermentationViewModel.new,
);

class FermentationViewModel extends Notifier<FermentationViewState> {
  @override
  FermentationViewState build() => const FermentationViewState();

  void setFormError(String? message) {
    state = state.copyWith(
      formError: message,
      clearError: message == null,
      lastTriggeredAlerts: const [],
    );
  }

  Future<bool> submitMeasurement({
    required FermentationLot lot,
    required FermentationProfile profile,
    required List<FermentationReading> existingReadings,
    required double temperaturaC,
    required double densidadGl,
    required bool frioActivado,
    required DateTime fechaMedicionUtc,
    String? observaciones,
  }) async {
    final hardError = FermentationRuleEngine.validateHardConstraints(
      temperaturaC: temperaturaC,
      densidadGl: densidadGl,
    );
    if (hardError != null) {
      state = state.copyWith(
        formError: hardError,
        lastTriggeredAlerts: const [],
      );
      return false;
    }

    state = state.copyWith(
      isSaving: true,
      clearError: true,
      lastTriggeredAlerts: const [],
    );
    try {
      final userId =
          ref.read(authProvider).currentUser?.id ?? DemoSeedService.enologoId;
      final alerts = await ref
          .read(fermentationRepositoryProvider)
          .recordMeasurement(
            lot: lot,
            profile: profile,
            existingReadings: existingReadings,
            userId: userId,
            temperaturaC: temperaturaC,
            densidadGl: densidadGl,
            frioActivado: frioActivado,
            fechaMedicionUtc: fechaMedicionUtc,
            observaciones: observaciones,
          );
      state = state.copyWith(
        isSaving: false,
        lastTriggeredAlerts: alerts,
        clearError: true,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isSaving: false,
        formError: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<bool> resolveAlert(String alertId) async {
    try {
      await ref.read(fermentationRepositoryProvider).resolveAlert(alertId);
      return true;
    } catch (e) {
      state = state.copyWith(
        formError: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }
}
