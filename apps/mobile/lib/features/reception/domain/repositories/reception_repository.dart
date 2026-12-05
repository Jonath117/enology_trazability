import 'package:enology_mobile/features/reception/domain/entities/reception_models.dart';

abstract interface class ReceptionRepository {
  Stream<List<GrapeReception>> watchReceptions();

  Stream<List<ReceptionWeighing>> watchWeighings(String receptionId);

  Future<List<ParcelaOption>> listParcelas();

  Future<EncubadoOptions> listEncubadoOptions();

  Future<MaturitySample?> getLatestAuthorizedSample(String proveedorParcelaId);

  Future<void> openReception({
    required ParcelaOption parcela,
    required String userId,
    required String modoPesaje,
    required String tipoContenedor,
    required double taraReferenciaKg,
    String? muestreoMadurezId,
  });

  Future<void> addWeighing({
    required GrapeReception activeReception,
    required double inputPesoKg,
    required int unidades,
    required double taraReferenciaKg,
  });

  Future<void> closeAndEncubar({
    required GrapeReception activeReception,
    required AvailableVesselOption vessel,
    required ProfileOption profile,
    required String codigoLote,
    required double brix,
    required double ph,
    required double acidez,
    required double mostoLitros,
  });

  Stream<List<MaturitySample>> watchMaturitySamples();

  Future<void> recordMaturitySample({
    required ParcelaOption parcela,
    required String userId,
    required double brix,
    required double ph,
    required double acidezTotalGl,
    required String estadoSanitario,
    required bool autorizadoCosecha,
    String? observaciones,
  });

  Future<void> setHarvestAuthorization({
    required String sampleId,
    required bool authorized,
  });
}
