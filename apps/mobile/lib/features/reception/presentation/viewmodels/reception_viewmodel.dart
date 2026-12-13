import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/reception/data/repositories/reception_repository_impl.dart';
import 'package:enology_mobile/features/reception/domain/entities/reception_models.dart';
import 'package:enology_mobile/features/reception/domain/maturity_validator.dart';
import 'package:enology_mobile/features/reception/domain/repositories/reception_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final receptionRepositoryProvider = Provider<ReceptionRepository>((ref) {
  return ReceptionRepositoryImpl(ref.watch(appDatabaseProvider));
});

final receptionsStreamProvider = StreamProvider<List<GrapeReception>>((ref) {
  return ref.watch(receptionRepositoryProvider).watchReceptions();
});

final receptionWeighingsProvider =
    StreamProvider.family<List<ReceptionWeighing>, String>((ref, receptionId) {
  return ref.watch(receptionRepositoryProvider).watchWeighings(receptionId);
});

final maturitySamplesStreamProvider = StreamProvider<List<MaturitySample>>((ref) {
  return ref.watch(receptionRepositoryProvider).watchMaturitySamples();
});

class ReceptionViewState {
  const ReceptionViewState({
    this.isBusy = false,
    this.errorMessage,
  });

  final bool isBusy;
  final String? errorMessage;

  ReceptionViewState copyWith({
    bool? isBusy,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ReceptionViewState(
      isBusy: isBusy ?? this.isBusy,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final receptionViewModelProvider =
    NotifierProvider<ReceptionViewModel, ReceptionViewState>(
  ReceptionViewModel.new,
);

class ReceptionViewModel extends Notifier<ReceptionViewState> {
  @override
  ReceptionViewState build() => const ReceptionViewState();

  void setError(String? message) {
    state = state.copyWith(
      errorMessage: message,
      clearError: message == null,
    );
  }

  Future<List<ParcelaOption>> loadParcelas() {
    return ref.read(receptionRepositoryProvider).listParcelas();
  }

  Future<EncubadoOptions> loadEncubadoOptions() {
    return ref.read(receptionRepositoryProvider).listEncubadoOptions();
  }

  Future<MaturitySample?> loadLatestAuthorizedSample(String parcelaId) {
    return ref
        .read(receptionRepositoryProvider)
        .getLatestAuthorizedSample(parcelaId);
  }

  Future<bool> openReception({
    required ParcelaOption parcela,
    required String modoPesaje,
    required String tipoContenedor,
    required double taraReferenciaKg,
    String? muestreoMadurezId,
  }) async {
    state = state.copyWith(isBusy: true, clearError: true);
    try {
      final userId =
          ref.read(authProvider).currentUser?.id ?? DemoSeedService.enologoId;
      await ref.read(receptionRepositoryProvider).openReception(
            parcela: parcela,
            userId: userId,
            modoPesaje: modoPesaje,
            tipoContenedor: tipoContenedor,
            taraReferenciaKg: taraReferenciaKg,
            muestreoMadurezId: muestreoMadurezId,
          );
      state = state.copyWith(isBusy: false, clearError: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<bool> addWeighing({
    required GrapeReception activeReception,
    required double inputPesoKg,
    required int unidades,
    required double taraReferenciaKg,
  }) async {
    state = state.copyWith(isBusy: true, clearError: true);
    try {
      await ref.read(receptionRepositoryProvider).addWeighing(
            activeReception: activeReception,
            inputPesoKg: inputPesoKg,
            unidades: unidades,
            taraReferenciaKg: taraReferenciaKg,
          );
      state = state.copyWith(isBusy: false, clearError: true);
      return true;
    } on ArgumentError catch (e) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: e.message.toString(),
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<bool> closeAndEncubar({
    required GrapeReception activeReception,
    required AvailableVesselOption vessel,
    required ProfileOption profile,
    required String codigoLote,
    required double brix,
    required double ph,
    required double acidez,
    required double mostoLitros,
  }) async {
    state = state.copyWith(isBusy: true, clearError: true);
    try {
      await ref.read(receptionRepositoryProvider).closeAndEncubar(
            activeReception: activeReception,
            vessel: vessel,
            profile: profile,
            codigoLote: codigoLote,
            brix: brix,
            ph: ph,
            acidez: acidez,
            mostoLitros: mostoLitros,
          );
      state = state.copyWith(isBusy: false, clearError: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<String?> recordMaturitySample({
    required ParcelaOption parcela,
    required double brix,
    required double ph,
    required double acidezTotalGl,
    required String estadoSanitario,
    required bool autorizadoCosecha,
    String? observaciones,
  }) async {
    final validationError = MaturityValidator.validate(
      brix: brix,
      ph: ph,
      acidezTotalGl: acidezTotalGl,
      estadoSanitario: estadoSanitario,
    );
    if (validationError != null) return validationError;

    state = state.copyWith(isBusy: true, clearError: true);
    try {
      final auth = ref.read(authProvider);
      final userId = auth.currentUser?.id ?? DemoSeedService.enologoId;
      final effectiveAuth = auth.isChiefEnologist && autorizadoCosecha;

      await ref.read(receptionRepositoryProvider).recordMaturitySample(
            parcela: parcela,
            userId: userId,
            brix: brix,
            ph: ph,
            acidezTotalGl: acidezTotalGl,
            estadoSanitario: estadoSanitario,
            autorizadoCosecha: effectiveAuth,
            observaciones: observaciones,
          );
      state = state.copyWith(isBusy: false, clearError: true);
      return null;
    } catch (e) {
      final msg = e.toString().replaceFirst('Exception: ', '');
      state = state.copyWith(isBusy: false, errorMessage: msg);
      return msg;
    }
  }

  Future<String?> setHarvestAuthorization({
    required String sampleId,
    required bool authorized,
  }) async {
    if (!ref.read(authProvider).isChiefEnologist) {
      const msg = 'Solo ENOLOGO_JEFE puede autorizar la cosecha.';
      state = state.copyWith(errorMessage: msg);
      return msg;
    }

    state = state.copyWith(isBusy: true, clearError: true);
    try {
      await ref.read(receptionRepositoryProvider).setHarvestAuthorization(
            sampleId: sampleId,
            authorized: authorized,
          );
      state = state.copyWith(isBusy: false, clearError: true);
      return null;
    } catch (e) {
      final msg = e.toString().replaceFirst('Exception: ', '');
      state = state.copyWith(isBusy: false, errorMessage: msg);
      return msg;
    }
  }
}
