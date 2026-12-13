import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/sync/data/datasources/sync_local_datasource.dart';
import 'package:enology_mobile/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:enology_mobile/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:enology_mobile/features/sync/domain/entities/sync_result.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements SyncRemoteDatasource {}

class _MockStorage extends Mock implements FlutterSecureStorage {}

void main() {
  test('SyncRepository hidrata outbox, marca SYNCED y aplica pull preservando passwordHash local', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await DemoSeedService(db).seedIfEmpty();
    await (db.update(db.usuarios)
          ..where((u) => u.id.equals(DemoSeedService.enologoId)))
        .write(const UsuariosCompanion(passwordHash: Value('sha256\$sal\$localhash')));

    const medId = 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1';
    final now = DateTime.utc(2026, 12, 5, 1, 0);
    await db.transaction(() async {
      await db.into(db.medicionesFermentacion).insert(
            MedicionesFermentacionCompanion.insert(
              id: medId,
              createdAt: now,
              updatedAt: now,
              loteVinoId: DemoSeedService.loteSyrahId,
              usuarioId: DemoSeedService.enologoId,
              fechaMedicion: now,
              temperaturaC: 26.5,
              densidadGl: 1034.0,
            ),
          );
      await enqueueOutbox(
        db,
        entidadNombre: 'mediciones_fermentacion',
        entidadId: medId,
        operacion: 'CREATE',
        payload: {'id': medId},
      );
    });

    final storage = _MockStorage();
    when(() => storage.read(key: any(named: 'key'))).thenAnswer((_) async => null);
    when(() => storage.write(key: any(named: 'key'), value: any(named: 'value')))
        .thenAnswer((_) async {});

    final remote = _MockRemote();
    List<PreparedOutboxChange>? capturedChanges;
    when(
      () => remote.pushBatch(
        apiBaseUrl: any(named: 'apiBaseUrl'),
        accessToken: any(named: 'accessToken'),
        deviceId: any(named: 'deviceId'),
        changes: any(named: 'changes'),
      ),
    ).thenAnswer((inv) async {
      capturedChanges = inv.namedArguments[#changes] as List<PreparedOutboxChange>;
      return SyncPushRemoteResponse(
        serverTimestampUtc: now,
        acceptedOutboxIds: capturedChanges!.map((c) => c.outboxId).toList(),
        rejected: const [],
      );
    });

    when(
      () => remote.pullChanges(
        apiBaseUrl: any(named: 'apiBaseUrl'),
        accessToken: any(named: 'accessToken'),
        sinceUtc: any(named: 'sinceUtc'),
      ),
    ).thenAnswer((_) async {
      return SyncPullRemoteResponse(
        serverTimestampUtc: now,
        entities: {
          'usuarios': [
            {
              'id': DemoSeedService.enologoId,
              'created_at': now.toIso8601String(),
              'updated_at': now.toIso8601String(),
              'is_deleted': false,
              'nombre': 'Elena',
              'apellido': 'Vargas',
              'correo': 'enologo@uvairenda.bo',
              'rol': 'ENOLOGO_JEFE',
              'estado': 'ACTIVO',
              'requiere_cambio_password': false,
            },
          ],
        },
      );
    });

    final repo = SyncRepositoryImpl(
      SyncLocalDatasource(db),
      remote,
      storage: storage,
    );

    final result = await repo.synchronize(
      apiBaseUrl: 'http://localhost:5000',
      accessToken: 'jwt',
    );

    expect(result.pushedCount, equals(1));
    expect(result.pulledCount, equals(1));
    expect(result.rejectedCount, equals(0));
    expect(capturedChanges!.single.payload['temperatura_c'], equals(26.5));
    expect(capturedChanges!.single.payload['lote_vino_id'], equals(DemoSeedService.loteSyrahId));

    final outboxRows = await db.select(db.syncOutbox).get();
    expect(outboxRows.single.estado, equals('SYNCED'));

    final medRow = await (db.select(db.medicionesFermentacion)
          ..where((t) => t.id.equals(medId)))
        .getSingle();
    expect(medRow.syncStatus, equals('SYNCED'));

    final enologa = await (db.select(db.usuarios)
          ..where((u) => u.id.equals(DemoSeedService.enologoId)))
        .getSingle();
    expect(enologa.passwordHash, equals('sha256\$sal\$localhash'));
  });

  test('SyncLocalDatasource marca FAILED e incrementa reintentos cuando el servidor rechaza', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await DemoSeedService(db).seedIfEmpty();
    const vesselId = 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbb1';
    final now = DateTime.utc(2026, 12, 5, 1, 0);

    await db.transaction(() async {
      await db.into(db.recipientes).insert(
            RecipientesCompanion.insert(
              id: vesselId,
              createdAt: now,
              updatedAt: now,
              codigoRecipiente: 'TQ-FAIL',
              tipo: 'TANQUE_ACERO',
              materialRoble: 'ACERO_INOX',
              capacidadLitros: 1000,
            ),
          );
      await enqueueOutbox(
        db,
        entidadNombre: 'recipientes',
        entidadId: vesselId,
        operacion: 'CREATE',
        payload: {'id': vesselId},
      );
    });

    final local = SyncLocalDatasource(db);
    final pending = await local.readPendingBatch();
    await local.markPushOutcomes(
      sentBatch: pending,
      acceptedOutboxIds: const [],
      rejected: [
        SyncRejectedDetail(
          outboxId: pending.single.outboxId,
          entityName: 'recipientes',
          entityId: vesselId,
          code: 'SYNC_FORBIDDEN_ROLE',
          reason: 'Solo ENOLOGO_JEFE puede crear recipientes.',
        ),
      ],
    );

    final outboxRow = await (db.select(db.syncOutbox)
          ..where((t) => t.id.equals(pending.single.outboxId)))
        .getSingle();
    expect(outboxRow.estado, equals('FAILED'));
    expect(outboxRow.reintentos, equals(1));
    expect(outboxRow.ultimoError, contains('SYNC_FORBIDDEN_ROLE'));
  });

  test('SyncLocalDatasource omite usuario entrante si correo colisiona con otro id local y aplica el resto del pull', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await DemoSeedService(db).seedIfEmpty();
    final now = DateTime.utc(2026, 12, 5, 1, 0);
    const localOrphanId = 'aaaaaaaa-1111-4111-8111-111111111199';
    const serverUserId = 'bbbbbbbb-2222-4222-8222-222222222299';
    const newVesselId = 'cccccccc-3333-4333-8333-333333333399';

    await db.into(db.usuarios).insert(
          UsuariosCompanion.insert(
            id: localOrphanId,
            createdAt: now,
            updatedAt: now,
            nombre: 'Maria',
            apellido: 'Local',
            correo: 'maria@gmail.com',
            rol: 'OPERARIO',
          ),
        );

    final local = SyncLocalDatasource(db);
    final applied = await local.applyPulledEntities({
      'usuarios': [
        {
          'id': serverUserId,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
          'is_deleted': false,
          'nombre': 'Maria',
          'apellido': 'Server',
          'correo': 'maria@gmail.com',
          'rol': 'OPERARIO',
          'estado': 'ACTIVO',
          'requiere_cambio_password': false,
        },
      ],
      'recipientes': [
        {
          'id': newVesselId,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
          'is_deleted': false,
          'codigo_recipiente': 'TQ-PULL-99',
          'tipo': 'TANQUE_ACERO',
          'material_roble': 'ACERO_INOX',
          'cantidad_unidades': 1,
          'capacidad_litros': 2000.0,
          'volumen_ocupado_litros': 0.0,
          'estado': 'DISPONIBLE',
        },
      ],
    });

    expect(applied, equals(2));
    final vessels = await (db.select(db.recipientes)
          ..where((v) => v.id.equals(newVesselId)))
        .get();
    expect(vessels, hasLength(1));
  });
}
