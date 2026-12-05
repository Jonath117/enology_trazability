import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/security/local_password_hasher.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthResult {
  const AuthResult({
    required this.user,
    required this.viaServer,
    required this.statusMessage,
  });

  final UsuarioRow user;
  final bool viaServer;
  final String statusMessage;
}

class AuthService {
  AuthService(this._db, this._seedService, {Dio? dio, FlutterSecureStorage? storage})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 2),
                receiveTimeout: const Duration(seconds: 3),
              ),
            ),
        _storage = storage ?? const FlutterSecureStorage();

  final AppDatabase _db;
  final DemoSeedService _seedService;
  final Dio _dio;
  final FlutterSecureStorage _storage;

  static const demoPassword = 'uvairenda123';
  static const _offlineTokenMarker = 'offline-local-session';

  Future<AuthResult> login({
    required String correo,
    required String password,
    required bool forceOffline,
    required String apiBaseUrl,
  }) async {
    await _seedService.seedIfEmpty();
    final normalizedEmail = correo.trim().toLowerCase();

    if (normalizedEmail.isEmpty || password.trim().isEmpty) {
      throw Exception('Ingresa correo y contraseña para continuar.');
    }

    if (!forceOffline) {
      try {
        final response = await _dio.post<Map<String, dynamic>>(
          '$apiBaseUrl/api/auth/login',
          data: {'correo': normalizedEmail, 'password': password},
        );
        final body = response.data;
        if (response.statusCode == 200 && body != null && body['user'] is Map) {
          final userJson = Map<String, dynamic>.from(body['user'] as Map);
          final token = body['accessToken']?.toString() ?? '';
          final userId = userJson['id'].toString();
          final now = DateTime.now().toUtc();
          final localHash = LocalPasswordHasher.hashPassword(password);

          await _saveSecureSession(
            token: token,
            userId: userId,
            offlinePasswordHash: localHash,
          );
          final row = UsuarioRow(
            id: userId,
            syncStatus: 'SYNCED',
            createdAt: now,
            updatedAt: now,
            isDeleted: false,
            nombre: userJson['nombre']?.toString() ?? '',
            apellido: userJson['apellido']?.toString() ?? '',
            correo: normalizedEmail,
            passwordHash: localHash,
            rol: userJson['rol']?.toString() ?? 'OPERARIO',
            estado: userJson['estado']?.toString() ?? 'ACTIVO',
            requiereCambioPassword:
                userJson['requiereCambioPassword'] as bool? ?? false,
            passwordUpdatedAt: now,
          );

          await _db.into(_db.usuarios).insertOnConflictUpdate(
                UsuariosCompanion.insert(
                  id: row.id,
                  syncStatus: const Value('SYNCED'),
                  createdAt: row.createdAt,
                  updatedAt: row.updatedAt,
                  nombre: row.nombre,
                  apellido: row.apellido,
                  correo: row.correo,
                  passwordHash: Value(localHash),
                  rol: row.rol,
                  estado: Value(row.estado),
                  requiereCambioPassword: Value(row.requiereCambioPassword),
                  passwordUpdatedAt: Value(now),
                ),
              );

          return AuthResult(
            user: row,
            viaServer: true,
            statusMessage: 'Autenticado online con API .NET + SQLite sincronizado',
          );
        }
      } on DioException catch (e) {
        if (e.response?.statusCode == 401) {
          throw Exception('Credenciales inválidas o usuario inactivo.');
        }
        // Si el backend no responde, cae al modo Offline-First local.
      } catch (_) {
        // Fallback offline ante error de red o plataforma.
      }
    }

    final localUser = await (_db.select(_db.usuarios)
          ..where((u) => u.correo.equals(normalizedEmail) & u.isDeleted.equals(false)))
        .getSingleOrNull();

    if (localUser == null) {
      throw Exception('Usuario no encontrado en la base local SQLite.');
    }
    if (localUser.estado != 'ACTIVO') {
      throw Exception('La cuenta se encuentra ${localUser.estado}.');
    }

    final storedHash =
        localUser.passwordHash ?? await _readSecureKey('offline_pwd_hash_${localUser.id}');

    if (storedHash != null && storedHash.isNotEmpty) {
      if (!LocalPasswordHasher.verifyPassword(password, storedHash)) {
        throw Exception('Contraseña incorrecta.');
      }
    } else if (password != demoPassword) {
      throw Exception('Contraseña incorrecta (demo local: $demoPassword).');
    }

    await _saveSecureSession(token: _offlineTokenMarker, userId: localUser.id);
    return AuthResult(
      user: localUser,
      viaServer: false,
      statusMessage: forceOffline
          ? 'Modo Avión activo — Validación local en SQLite WAL'
          : 'Sin servidor activo — Sesión Offline-First habilitada en SQLite WAL',
    );
  }

  Future<AuthResult?> restoreSavedSession() async {
    await _seedService.seedIfEmpty();
    final userId = await _readSecureKey('user_id');
    final token = await _readSecureKey('jwt_token');
    if (userId == null || userId.isEmpty || token == null || token.isEmpty) {
      return null;
    }

    final localUser = await (_db.select(_db.usuarios)
          ..where((u) => u.id.equals(userId) & u.isDeleted.equals(false)))
        .getSingleOrNull();

    if (localUser == null || localUser.estado != 'ACTIVO') {
      await clearSecureSession();
      return null;
    }

    return AuthResult(
      user: localUser,
      viaServer: token != _offlineTokenMarker,
      statusMessage: 'Sesión offline restaurada (< 50 ms)',
    );
  }

  Future<String?> readAccessToken() async {
    final token = await _readSecureKey('jwt_token');
    if (token == null || token.isEmpty || token == _offlineTokenMarker) {
      return null;
    }
    return token;
  }

  Future<void> _saveSecureSession({
    required String token,
    required String userId,
    String? offlinePasswordHash,
  }) async {
    try {
      await _storage.write(key: 'jwt_token', value: token);
      await _storage.write(key: 'user_id', value: userId);
      if (offlinePasswordHash != null && offlinePasswordHash.isNotEmpty) {
        await _storage.write(
          key: 'offline_pwd_hash_$userId',
          value: offlinePasswordHash,
        );
      }
    } catch (_) {
      // En entornos de prueba sin keystore nativo se ignora de forma segura.
    }
  }

  Future<String?> _readSecureKey(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSecureSession() async {
    try {
      await _storage.delete(key: 'jwt_token');
      await _storage.delete(key: 'user_id');
    } catch (_) {}
  }
}
