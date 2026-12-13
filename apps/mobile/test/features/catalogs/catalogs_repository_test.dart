import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/features/catalogs/data/admin_catalogs_remote_service.dart';
import 'package:enology_mobile/features/catalogs/data/repositories/catalogs_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAdminRemote extends Mock implements AdminCatalogsRemoteService {}

void main() {
  test('createUser lanza RemoteRejectedException sin token y no encola en outbox', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final remote = _MockAdminRemote();
    final repo = CatalogsRepositoryImpl(db, remote: remote);

    await expectLater(
      repo.createUser(
        nombre: 'Maria',
        apellido: 'Lopez',
        correo: 'maria@gmail.com',
        password: 'hola12345',
        rol: 'OPERARIO',
        apiBaseUrl: 'http://localhost:5000',
        accessToken: null,
      ),
      throwsA(isA<RemoteRejectedException>()),
    );

    await expectLater(
      repo.createUser(
        nombre: 'Maria',
        apellido: 'Lopez',
        correo: 'maria@gmail.com',
        password: 'hola12345',
        rol: 'OPERARIO',
        apiBaseUrl: 'http://localhost:5000',
        accessToken: '',
      ),
      throwsA(isA<RemoteRejectedException>()),
    );

    expect(await db.select(db.usuarios).get(), isEmpty);
    expect(await db.select(db.syncOutbox).get(), isEmpty);
    verifyZeroInteractions(remote);
  });

  test('createUser lanza RemoteRejectedException cuando API no responde y no guarda usuario local', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final remote = _MockAdminRemote();
    when(
      () => remote.createUser(
        apiBaseUrl: any(named: 'apiBaseUrl'),
        token: any(named: 'token'),
        nombre: any(named: 'nombre'),
        apellido: any(named: 'apellido'),
        correo: any(named: 'correo'),
        password: any(named: 'password'),
        rol: any(named: 'rol'),
      ),
    ).thenAnswer((_) async => null);

    final repo = CatalogsRepositoryImpl(db, remote: remote);

    await expectLater(
      repo.createUser(
        nombre: 'Maria',
        apellido: 'Lopez',
        correo: 'maria@gmail.com',
        password: 'hola12345',
        rol: 'OPERARIO',
        apiBaseUrl: 'http://localhost:5000',
        accessToken: 'jwt-token',
      ),
      throwsA(isA<RemoteRejectedException>()),
    );

    expect(await db.select(db.usuarios).get(), isEmpty);
    expect(await db.select(db.syncOutbox).get(), isEmpty);
  });

  test('createUser guarda SYNCED con hash local y sin outbox cuando API responde id', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final remote = _MockAdminRemote();
    const serverId = 'aaaaaaaa-bbbb-4ccc-8ddd-eeeeeeeeeeee';
    when(
      () => remote.createUser(
        apiBaseUrl: any(named: 'apiBaseUrl'),
        token: any(named: 'token'),
        nombre: any(named: 'nombre'),
        apellido: any(named: 'apellido'),
        correo: any(named: 'correo'),
        password: any(named: 'password'),
        rol: any(named: 'rol'),
      ),
    ).thenAnswer((_) async => {'id': serverId});

    final repo = CatalogsRepositoryImpl(db, remote: remote);

    await repo.createUser(
      nombre: 'Maria',
      apellido: 'Lopez',
      correo: 'maria@gmail.com',
      password: 'hola12345',
      rol: 'OPERARIO',
      apiBaseUrl: 'http://localhost:5000',
      accessToken: 'jwt-token',
    );

    final users = await db.select(db.usuarios).get();
    expect(users, hasLength(1));
    expect(users.single.id, equals(serverId));
    expect(users.single.syncStatus, equals('SYNCED'));
    expect(users.single.passwordHash, isNotNull);
    expect(users.single.passwordHash, isNotEmpty);
    expect(await db.select(db.syncOutbox).get(), isEmpty);
  });
}
