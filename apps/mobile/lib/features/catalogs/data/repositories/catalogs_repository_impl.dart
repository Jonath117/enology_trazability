import 'package:drift/drift.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/security/local_password_hasher.dart';
import 'package:enology_mobile/features/catalogs/data/admin_catalogs_remote_service.dart';
import 'package:enology_mobile/features/catalogs/domain/entities/catalog_models.dart';
import 'package:enology_mobile/features/catalogs/domain/repositories/catalogs_repository.dart';

class CatalogsRepositoryImpl implements CatalogsRepository {
  CatalogsRepositoryImpl(this._db, {AdminCatalogsRemoteService? remote})
      : _remote = remote ?? AdminCatalogsRemoteService();

  final AppDatabase _db;
  final AdminCatalogsRemoteService _remote;

  @override
  Stream<List<VesselItem>> watchVessels() {
    final query = _db.select(_db.recipientes)
      ..where((t) => t.isDeleted.equals(false))
      ..orderBy([(t) => OrderingTerm.asc(t.codigoRecipiente)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (r) => VesselItem(
                  id: r.id,
                  codigoRecipiente: r.codigoRecipiente,
                  tipo: r.tipo,
                  materialRoble: r.materialRoble,
                  cantidadUnidades: r.cantidadUnidades,
                  capacidadLitros: r.capacidadLitros,
                  volumenOcupadoLitros: r.volumenOcupadoLitros,
                  estado: r.estado,
                ),
              )
              .toList(),
        );
  }

  @override
  Stream<List<FermentationProfileItem>> watchProfiles() {
    final query = _db.select(_db.parametrosFermentacion)
      ..where((t) => t.isDeleted.equals(false))
      ..orderBy([(t) => OrderingTerm.asc(t.nombrePerfil)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (p) => FermentationProfileItem(
                  id: p.id,
                  nombrePerfil: p.nombrePerfil,
                  estiloVino: p.estiloVino,
                  tempMinC: p.tempMinC,
                  tempMaxC: p.tempMaxC,
                  deltaDensidadMinDiaria: p.deltaDensidadMinDiaria,
                  frecuenciaMedicionHoras: p.frecuenciaMedicionHoras,
                ),
              )
              .toList(),
        );
  }

  @override
  Stream<List<ManagedUserItem>> watchUsers() {
    final query = _db.select(_db.usuarios)
      ..where((u) => u.isDeleted.equals(false))
      ..orderBy([(u) => OrderingTerm.asc(u.nombre)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (u) => ManagedUserItem(
                  id: u.id,
                  nombre: u.nombre,
                  apellido: u.apellido,
                  correo: u.correo,
                  rol: u.rol,
                  estado: u.estado,
                ),
              )
              .toList(),
        );
  }

  @override
  Stream<List<ParcelaCatalogItem>> watchParcelas() {
    final query = _db.select(_db.proveedoresParcelas)
      ..where((p) => p.isDeleted.equals(false))
      ..orderBy([(p) => OrderingTerm.asc(p.codigoParcela)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (p) => ParcelaCatalogItem(
                  id: p.id,
                  nombreProveedor: p.nombreProveedor,
                  codigoParcela: p.codigoParcela,
                  ubicacionVinedo: p.ubicacionVinedo,
                  variedadPrincipal: p.variedadPrincipal,
                ),
              )
              .toList(),
        );
  }

  @override
  Future<void> createVessel({
    required String codigo,
    required String tipo,
    required String materialRoble,
    required int cantidadUnidades,
    required double capacidadLitros,
    required String apiBaseUrl,
    String? accessToken,
  }) async {
    var id = uuidGenerator.v4();
    var syncStatus = 'PENDING';
    final now = DateTime.now().toUtc();

    if (accessToken != null && accessToken.isNotEmpty) {
      final remoteRes = await _remote.createVessel(
        apiBaseUrl: apiBaseUrl,
        token: accessToken,
        codigoRecipiente: codigo,
        tipo: tipo,
        materialRoble: materialRoble,
        cantidadUnidades: cantidadUnidades,
        capacidadLitros: capacidadLitros,
      );
      if (remoteRes != null && remoteRes['id'] != null) {
        id = remoteRes['id'].toString();
        syncStatus = 'SYNCED';
      }
    }

    await _db.transaction(() async {
      await _db.into(_db.recipientes).insert(
            RecipientesCompanion.insert(
              id: id,
              syncStatus: Value(syncStatus),
              createdAt: now,
              updatedAt: now,
              codigoRecipiente: codigo,
              tipo: tipo,
              materialRoble: materialRoble,
              cantidadUnidades: Value(cantidadUnidades),
              capacidadLitros: capacidadLitros,
            ),
          );
      if (syncStatus == 'PENDING') {
        await enqueueOutbox(
          _db,
          entidadNombre: 'recipientes',
          entidadId: id,
          operacion: 'CREATE',
          payload: {
            'id': id,
            'codigo_recipiente': codigo,
            'tipo': tipo,
            'material_roble': materialRoble,
            'cantidad_unidades': cantidadUnidades,
            'capacidad_litros': capacidadLitros,
          },
        );
      }
    });
  }

  @override
  Future<void> createFermentationProfile({
    required String nombrePerfil,
    required String estiloVino,
    required double tempMinC,
    required double tempMaxC,
    required double deltaDensidadMinDiaria,
    required int frecuenciaMedicionHoras,
    required String apiBaseUrl,
    String? accessToken,
  }) async {
    var id = uuidGenerator.v4();
    var syncStatus = 'PENDING';
    final now = DateTime.now().toUtc();

    if (accessToken != null && accessToken.isNotEmpty) {
      final remoteRes = await _remote.createFermentationProfile(
        apiBaseUrl: apiBaseUrl,
        token: accessToken,
        nombrePerfil: nombrePerfil,
        estiloVino: estiloVino,
        tempMinC: tempMinC,
        tempMaxC: tempMaxC,
        deltaDensidadMinDiaria: deltaDensidadMinDiaria,
        frecuenciaMedicionHoras: frecuenciaMedicionHoras,
      );
      if (remoteRes != null && remoteRes['id'] != null) {
        id = remoteRes['id'].toString();
        syncStatus = 'SYNCED';
      }
    }

    await _db.transaction(() async {
      await _db.into(_db.parametrosFermentacion).insert(
            ParametrosFermentacionCompanion.insert(
              id: id,
              syncStatus: Value(syncStatus),
              createdAt: now,
              updatedAt: now,
              nombrePerfil: nombrePerfil,
              estiloVino: estiloVino,
              tempMinC: tempMinC,
              tempMaxC: tempMaxC,
              deltaDensidadMinDiaria: deltaDensidadMinDiaria,
              frecuenciaMedicionHoras: frecuenciaMedicionHoras,
            ),
          );
      if (syncStatus == 'PENDING') {
        await enqueueOutbox(
          _db,
          entidadNombre: 'parametros_fermentacion',
          entidadId: id,
          operacion: 'CREATE',
          payload: {
            'id': id,
            'nombre_perfil': nombrePerfil,
            'estilo_vino': estiloVino,
            'temp_min_c': tempMinC,
            'temp_max_c': tempMaxC,
            'delta_densidad_min_diaria': deltaDensidadMinDiaria,
            'frecuencia_medicion_horas': frecuenciaMedicionHoras,
          },
        );
      }
    });
  }

  @override
  Future<void> createUser({
    required String nombre,
    required String apellido,
    required String correo,
    required String password,
    required String rol,
    required String apiBaseUrl,
    String? accessToken,
  }) async {
    var id = uuidGenerator.v4();
    var syncStatus = 'PENDING';
    final now = DateTime.now().toUtc();
    final localHash = LocalPasswordHasher.hashPassword(password);

    if (accessToken != null && accessToken.isNotEmpty) {
      final remoteRes = await _remote.createUser(
        apiBaseUrl: apiBaseUrl,
        token: accessToken,
        nombre: nombre,
        apellido: apellido,
        correo: correo,
        password: password,
        rol: rol,
      );
      if (remoteRes != null && remoteRes['id'] != null) {
        id = remoteRes['id'].toString();
        syncStatus = 'SYNCED';
      }
    }

    await _db.transaction(() async {
      await _db.into(_db.usuarios).insert(
            UsuariosCompanion.insert(
              id: id,
              syncStatus: Value(syncStatus),
              createdAt: now,
              updatedAt: now,
              nombre: nombre,
              apellido: apellido,
              correo: correo,
              passwordHash: Value(localHash),
              rol: rol,
              estado: const Value('ACTIVO'),
              requiereCambioPassword: const Value(false),
              passwordUpdatedAt: Value(now),
            ),
          );
      if (syncStatus == 'PENDING') {
        await enqueueOutbox(
          _db,
          entidadNombre: 'usuarios',
          entidadId: id,
          operacion: 'CREATE',
          payload: {
            'id': id,
            'nombre': nombre,
            'apellido': apellido,
            'correo': correo,
            'rol': rol,
            'estado': 'ACTIVO',
          },
        );
      }
    });
  }

  @override
  Future<void> toggleUserStatus({
    required ManagedUserItem user,
    required String apiBaseUrl,
    String? accessToken,
  }) async {
    final nextStatus = user.estado == 'ACTIVO' ? 'INACTIVO' : 'ACTIVO';
    var syncStatus = 'PENDING';
    final now = DateTime.now().toUtc();

    if (accessToken != null && accessToken.isNotEmpty) {
      final remoteRes = await _remote.updateUserStatus(
        apiBaseUrl: apiBaseUrl,
        token: accessToken,
        userId: user.id,
        estado: nextStatus,
      );
      if (remoteRes != null) {
        syncStatus = 'SYNCED';
      }
    }

    await _db.transaction(() async {
      await (_db.update(_db.usuarios)..where((u) => u.id.equals(user.id))).write(
        UsuariosCompanion(
          estado: Value(nextStatus),
          syncStatus: Value(syncStatus),
          updatedAt: Value(now),
        ),
      );
      if (syncStatus == 'PENDING') {
        await enqueueOutbox(
          _db,
          entidadNombre: 'usuarios',
          entidadId: user.id,
          operacion: 'UPDATE',
          payload: {
            'id': user.id,
            'estado': nextStatus,
          },
        );
      }
    });
  }

  @override
  Future<void> createParcela({
    required String nombreProveedor,
    required String codigoParcela,
    required String ubicacionVinedo,
    required String variedadPrincipal,
    required String apiBaseUrl,
    String? accessToken,
  }) async {
    final normalizedCode = codigoParcela.trim().toUpperCase();
    final duplicate = await (_db.select(_db.proveedoresParcelas)
          ..where((p) => p.codigoParcela.equals(normalizedCode)))
        .getSingleOrNull();
    if (duplicate != null) {
      throw const RemoteRejectedException(
        'Ya existe una parcela registrada con ese código.',
      );
    }

    var id = uuidGenerator.v4();
    var syncStatus = 'PENDING';
    final now = DateTime.now().toUtc();

    if (accessToken != null && accessToken.isNotEmpty) {
      final remoteRes = await _remote.createParcela(
        apiBaseUrl: apiBaseUrl,
        token: accessToken,
        nombreProveedor: nombreProveedor,
        codigoParcela: normalizedCode,
        ubicacionVinedo: ubicacionVinedo,
        variedadPrincipal: variedadPrincipal,
      );
      if (remoteRes != null && remoteRes['id'] != null) {
        id = remoteRes['id'].toString();
        syncStatus = 'SYNCED';
      }
    }

    await _db.transaction(() async {
      await _db.into(_db.proveedoresParcelas).insert(
            ProveedoresParcelasCompanion.insert(
              id: id,
              syncStatus: Value(syncStatus),
              createdAt: now,
              updatedAt: now,
              nombreProveedor: nombreProveedor,
              codigoParcela: normalizedCode,
              ubicacionVinedo: ubicacionVinedo,
              variedadPrincipal: variedadPrincipal,
            ),
          );
      if (syncStatus == 'PENDING') {
        await enqueueOutbox(
          _db,
          entidadNombre: 'proveedores_parcelas',
          entidadId: id,
          operacion: 'CREATE',
          payload: {
            'id': id,
            'nombre_proveedor': nombreProveedor,
            'codigo_parcela': normalizedCode,
            'ubicacion_vinedo': ubicacionVinedo,
            'variedad_principal': variedadPrincipal,
          },
        );
      }
    });
  }
}
