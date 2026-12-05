import 'package:enology_mobile/features/catalogs/domain/entities/catalog_models.dart';

abstract interface class CatalogsRepository {
  Stream<List<VesselItem>> watchVessels();

  Stream<List<FermentationProfileItem>> watchProfiles();

  Stream<List<ManagedUserItem>> watchUsers();

  Stream<List<ParcelaCatalogItem>> watchParcelas();

  Future<void> createVessel({
    required String codigo,
    required String tipo,
    required String materialRoble,
    required int cantidadUnidades,
    required double capacidadLitros,
    required String apiBaseUrl,
    String? accessToken,
  });

  Future<void> createFermentationProfile({
    required String nombrePerfil,
    required String estiloVino,
    required double tempMinC,
    required double tempMaxC,
    required double deltaDensidadMinDiaria,
    required int frecuenciaMedicionHoras,
    required String apiBaseUrl,
    String? accessToken,
  });

  Future<void> createUser({
    required String nombre,
    required String apellido,
    required String correo,
    required String password,
    required String rol,
    required String apiBaseUrl,
    String? accessToken,
  });

  Future<void> toggleUserStatus({
    required ManagedUserItem user,
    required String apiBaseUrl,
    String? accessToken,
  });

  Future<void> createParcela({
    required String nombreProveedor,
    required String codigoParcela,
    required String ubicacionVinedo,
    required String variedadPrincipal,
    required String apiBaseUrl,
    String? accessToken,
  });
}
