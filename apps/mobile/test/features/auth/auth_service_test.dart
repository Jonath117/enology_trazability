import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/security/local_password_hasher.dart';
import 'package:enology_mobile/features/auth/data/auth_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  test('LocalPasswordHasher genera hash salado y verifica en tiempo constante', () {
    final hash = LocalPasswordHasher.hashPassword('ClaveEnologia2026!', salt: 'sal01');
    expect(hash.startsWith('sha256\$sal01\$'), isTrue);
    expect(LocalPasswordHasher.verifyPassword('ClaveEnologia2026!', hash), isTrue);
    expect(LocalPasswordHasher.verifyPassword('OtraClave', hash), isFalse);
  });

  test('DemoSeedService y AuthService autentican offline en SQLite WAL', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final storage = _MockSecureStorage();
    when(() => storage.write(key: any(named: 'key'), value: any(named: 'value')))
        .thenAnswer((_) async {});
    when(() => storage.read(key: any(named: 'key'))).thenAnswer((_) async => null);
    when(() => storage.delete(key: any(named: 'key')))
        .thenAnswer((_) async {});

    final seed = DemoSeedService(db);
    final auth = AuthService(db, seed, storage: storage);

    final res = await auth.login(
      correo: 'enologo@uvairenda.bo',
      password: AuthService.demoPassword,
      forceOffline: true,
      apiBaseUrl: 'http://localhost:5000',
    );

    expect(res.viaServer, isFalse);
    expect(res.user.rol, equals('ENOLOGO_JEFE'));
    expect((await db.select(db.lotesVino).get()).length, equals(1));
    expect((await db.select(db.medicionesFermentacion).get()).length, equals(5));
  });

  test('AuthService valida passwordHash real en modo offline', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final storage = _MockSecureStorage();
    when(() => storage.write(key: any(named: 'key'), value: any(named: 'value')))
        .thenAnswer((_) async {});
    when(() => storage.read(key: any(named: 'key'))).thenAnswer((_) async => null);
    when(() => storage.delete(key: any(named: 'key')))
        .thenAnswer((_) async {});

    final seed = DemoSeedService(db);
    await seed.seedIfEmpty();
    final customHash = LocalPasswordHasher.hashPassword('MiClaveReal99');
    await (db.update(db.usuarios)
          ..where((u) => u.id.equals(DemoSeedService.operarioId)))
        .write(UsuariosCompanion(passwordHash: Value(customHash)));

    final auth = AuthService(db, seed, storage: storage);

    await expectLater(
      () => auth.login(
        correo: 'operario@uvairenda.bo',
        password: AuthService.demoPassword,
        forceOffline: true,
        apiBaseUrl: 'http://localhost:5000',
      ),
      throwsA(isA<Exception>()),
    );

    final ok = await auth.login(
      correo: 'operario@uvairenda.bo',
      password: 'MiClaveReal99',
      forceOffline: true,
      apiBaseUrl: 'http://localhost:5000',
    );
    expect(ok.user.rol, equals('OPERARIO'));
  });

  test('restoreSavedSession restaura usuario activo y limpia sesion si esta inactivo', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final store = <String, String?>{
      'user_id': DemoSeedService.enologoId,
      'jwt_token': 'jwt-demo-token',
    };
    final storage = _MockSecureStorage();
    when(() => storage.read(key: any(named: 'key'))).thenAnswer(
      (inv) async => store[inv.namedArguments[#key] as String],
    );
    when(() => storage.delete(key: any(named: 'key'))).thenAnswer((inv) async {
      store.remove(inv.namedArguments[#key] as String);
    });

    final auth = AuthService(db, DemoSeedService(db), storage: storage);

    final restored = await auth.restoreSavedSession();
    expect(restored, isNotNull);
    expect(restored!.user.id, equals(DemoSeedService.enologoId));
    expect(await auth.readAccessToken(), equals('jwt-demo-token'));

    await (db.update(db.usuarios)
          ..where((u) => u.id.equals(DemoSeedService.enologoId)))
        .write(const UsuariosCompanion(estado: Value('INACTIVO')));

    final blocked = await auth.restoreSavedSession();
    expect(blocked, isNull);
    expect(store.containsKey('jwt_token'), isFalse);
    expect(store.containsKey('user_id'), isFalse);
  });
}
