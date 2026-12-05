import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/auth/data/auth_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  test('DemoSeedService y AuthService autentican offline en SQLite WAL', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final storage = _MockSecureStorage();
    when(() => storage.write(key: any(named: 'key'), value: any(named: 'value')))
        .thenAnswer((_) async {});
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
}
