import '../entities/sync_result.dart';

abstract interface class SyncRepository {
  Stream<int> watchPendingOutboxCount();

  Future<SyncResult> synchronize({
    required String apiBaseUrl,
    required String accessToken,
    String deviceId = 'android-offline-client',
  });
}
