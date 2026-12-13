import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/catalogs/data/admin_catalogs_remote_service.dart';
import 'package:enology_mobile/features/catalogs/data/repositories/catalogs_repository_impl.dart';
import 'package:enology_mobile/features/catalogs/domain/catalog_validators.dart';
import 'package:enology_mobile/features/catalogs/domain/entities/catalog_models.dart';
import 'package:enology_mobile/features/catalogs/domain/repositories/catalogs_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final catalogsRepositoryProvider = Provider<CatalogsRepository>((ref) {
  return CatalogsRepositoryImpl(ref.watch(appDatabaseProvider));
});

final vesselsStreamProvider = StreamProvider<List<VesselItem>>((ref) {
  return ref.watch(catalogsRepositoryProvider).watchVessels();
});

final profilesStreamProvider =
    StreamProvider<List<FermentationProfileItem>>((ref) {
  return ref.watch(catalogsRepositoryProvider).watchProfiles();
});

final usersStreamProvider = StreamProvider<List<ManagedUserItem>>((ref) {
  return ref.watch(catalogsRepositoryProvider).watchUsers();
});

final parcelasStreamProvider = StreamProvider<List<ParcelaCatalogItem>>((ref) {
  return ref.watch(catalogsRepositoryProvider).watchParcelas();
});

final catalogsViewModelProvider =
    NotifierProvider<CatalogsViewModel, bool>(CatalogsViewModel.new);

class CatalogsViewModel extends Notifier<bool> {
  @override
  bool build() => false;

  Future<String?> _activeOnlineToken() async {
    final auth = ref.read(authProvider);
    if (auth.isOfflineMode) return null;
    return ref.read(authServiceProvider).readAccessToken();
  }

  Future<String?> createVessel({
    required String codigo,
    required String tipo,
    required String materialRoble,
    required int cantidadUnidades,
    required double capacidadLitros,
  }) async {
    final validationError = CatalogValidators.validateVessel(
      codigo: codigo,
      tipo: tipo,
      materialRoble: materialRoble,
      cantidadUnidades: cantidadUnidades,
      capacidadLitros: capacidadLitros,
    );
    if (validationError != null) return validationError;

    state = true;
    try {
      final token = await _activeOnlineToken();
      await ref.read(catalogsRepositoryProvider).createVessel(
            codigo: codigo.trim(),
            tipo: tipo,
            materialRoble: materialRoble,
            cantidadUnidades: cantidadUnidades,
            capacidadLitros: capacidadLitros,
            apiBaseUrl: ref.read(authProvider).apiBaseUrl,
            accessToken: token,
          );
      return null;
    } on RemoteRejectedException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    } finally {
      state = false;
    }
  }

  Future<String?> createFermentationProfile({
    required String nombrePerfil,
    required String estiloVino,
    required double tempMinC,
    required double tempMaxC,
    required double deltaDensidadMinDiaria,
    required int frecuenciaMedicionHoras,
  }) async {
    final validationError = CatalogValidators.validateFermentationProfile(
      nombrePerfil: nombrePerfil,
      estiloVino: estiloVino,
      tempMinC: tempMinC,
      tempMaxC: tempMaxC,
      deltaDensidadMinDiaria: deltaDensidadMinDiaria,
      frecuenciaMedicionHoras: frecuenciaMedicionHoras,
    );
    if (validationError != null) return validationError;

    state = true;
    try {
      final token = await _activeOnlineToken();
      await ref.read(catalogsRepositoryProvider).createFermentationProfile(
            nombrePerfil: nombrePerfil.trim(),
            estiloVino: estiloVino,
            tempMinC: tempMinC,
            tempMaxC: tempMaxC,
            deltaDensidadMinDiaria: deltaDensidadMinDiaria,
            frecuenciaMedicionHoras: frecuenciaMedicionHoras,
            apiBaseUrl: ref.read(authProvider).apiBaseUrl,
            accessToken: token,
          );
      return null;
    } on RemoteRejectedException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    } finally {
      state = false;
    }
  }

  Future<String?> createUser({
    required String nombre,
    required String apellido,
    required String correo,
    required String password,
    required String rol,
  }) async {
    final normalizedEmail = correo.trim().toLowerCase();
    final validationError = CatalogValidators.validateNewUser(
      nombre: nombre,
      apellido: apellido,
      correo: normalizedEmail,
      password: password,
      rol: rol,
    );
    if (validationError != null) return validationError;

    final auth = ref.read(authProvider);
    if (auth.isOfflineMode) {
      return 'Crear usuarios requiere conexión activa con el servidor. Cambia a modo Online e inicia sesión con conexión.';
    }

    state = true;
    try {
      final token = await _activeOnlineToken();
      if (token == null || token.isEmpty) {
        return 'Tu sesión actual se inició sin conexión. Cierra sesión e inicia sesión en modo Online para crear nuevos usuarios.';
      }
      await ref.read(catalogsRepositoryProvider).createUser(
            nombre: nombre.trim(),
            apellido: apellido.trim(),
            correo: normalizedEmail,
            password: password,
            rol: rol,
            apiBaseUrl: auth.apiBaseUrl,
            accessToken: token,
          );
      return null;
    } on RemoteRejectedException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    } finally {
      state = false;
    }
  }

  Future<String?> toggleUserStatus(ManagedUserItem user) async {
    state = true;
    try {
      final token = await _activeOnlineToken();
      await ref.read(catalogsRepositoryProvider).toggleUserStatus(
            user: user,
            apiBaseUrl: ref.read(authProvider).apiBaseUrl,
            accessToken: token,
          );
      return null;
    } on RemoteRejectedException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    } finally {
      state = false;
    }
  }

  Future<String?> createParcela({
    required String nombreProveedor,
    required String codigoParcela,
    required String ubicacionVinedo,
    required String variedadPrincipal,
  }) async {
    final validationError = CatalogValidators.validateParcela(
      nombreProveedor: nombreProveedor,
      codigoParcela: codigoParcela,
      ubicacionVinedo: ubicacionVinedo,
      variedadPrincipal: variedadPrincipal,
    );
    if (validationError != null) return validationError;

    state = true;
    try {
      final token = await _activeOnlineToken();
      await ref.read(catalogsRepositoryProvider).createParcela(
            nombreProveedor: nombreProveedor.trim(),
            codigoParcela: codigoParcela.trim().toUpperCase(),
            ubicacionVinedo: ubicacionVinedo.trim(),
            variedadPrincipal: variedadPrincipal.trim(),
            apiBaseUrl: ref.read(authProvider).apiBaseUrl,
            accessToken: token,
          );
      return null;
    } on RemoteRejectedException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    } finally {
      state = false;
    }
  }
}
