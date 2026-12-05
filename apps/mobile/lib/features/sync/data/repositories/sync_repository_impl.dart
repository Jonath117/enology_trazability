import 'package:enology_mobile/features/sync/data/datasources/sync_local_datasource.dart';
import 'package:enology_mobile/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:enology_mobile/features/sync/domain/entities/sync_result.dart';
import 'package:enology_mobile/features/sync/domain/repositories/sync_repository.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SyncRepositoryImpl implements SyncRepository {
  SyncRepositoryImpl(
    this._local,
    this._remote, {
    FlutterSecureStorage? storage,
  }) : _storage = storage ?? const FlutterSecureStorage();

  final SyncLocalDatasource _local;
  final SyncRemoteDatasource _remote;
  final FlutterSecureStorage _storage;

  static const _lastSyncKey = 'last_sync_utc';

  @override
  Stream<int> watchPendingOutboxCount() => _local.watchPendingOutboxCount();

  @override
  Future<SyncResult> synchronize({
    required String apiBaseUrl,
    required String accessToken,
    String deviceId = 'android-offline-client',
  }) async {
    var pushedCount = 0;
    var rejectedDetails = <SyncRejectedDetail>[];

    final pending = await _local.readPendingBatch();
    if (pending.isNotEmpty) {
      final pushRes = await _remote.pushBatch(
        apiBaseUrl: apiBaseUrl,
        accessToken: accessToken,
        deviceId: deviceId,
        changes: pending,
      );

      await _local.markPushOutcomes(
        sentBatch: pending,
        acceptedOutboxIds: pushRes.acceptedOutboxIds,
        rejected: pushRes.rejected,
      );

      pushedCount = pushRes.acceptedOutboxIds.length;
      rejectedDetails = pushRes.rejected;
    }

    final sinceUtc = await _readLastSyncUtc();
    final pullRes = await _remote.pullChanges(
      apiBaseUrl: apiBaseUrl,
      accessToken: accessToken,
      sinceUtc: sinceUtc,
    );

    final pulledCount = await _local.applyPulledEntities(pullRes.entities);
    await _writeLastSyncUtc(pullRes.serverTimestampUtc);

    final msg = rejectedDetails.isEmpty
        ? 'Sincronizado: $pushedCount enviados, $pulledCount actualizados.'
        : 'Sincronizado con observaciones: $pushedCount OK, ${rejectedDetails.length} rechazados, $pulledCount recibidos.';

    return SyncResult(
      pushedCount: pushedCount,
      pulledCount: pulledCount,
      rejectedCount: rejectedDetails.length,
      serverTimestampUtc: pullRes.serverTimestampUtc,
      message: msg,
      rejectedDetails: rejectedDetails,
    );
  }

  Future<DateTime?> _readLastSyncUtc() async {
    try {
      final raw = await _storage.read(key: _lastSyncKey);
      if (raw == null || raw.isEmpty) return null;
      return DateTime.tryParse(raw)?.toUtc();
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeLastSyncUtc(DateTime utc) async {
    try {
      await _storage.write(
        key: _lastSyncKey,
        value: utc.toUtc().toIso8601String(),
      );
    } catch (_) {
      // Ignorado en entornos de test sin keystore nativo.
    }
  }
}
