import 'package:dio/dio.dart';
import 'package:enology_mobile/features/sync/data/datasources/sync_local_datasource.dart';
import 'package:enology_mobile/features/sync/domain/entities/sync_result.dart';

class SyncPushRemoteResponse {
  const SyncPushRemoteResponse({
    required this.serverTimestampUtc,
    required this.acceptedOutboxIds,
    required this.rejected,
  });

  final DateTime serverTimestampUtc;
  final List<String> acceptedOutboxIds;
  final List<SyncRejectedDetail> rejected;
}

class SyncPullRemoteResponse {
  const SyncPullRemoteResponse({
    required this.serverTimestampUtc,
    required this.entities,
  });

  final DateTime serverTimestampUtc;
  final Map<String, List<Map<String, dynamic>>> entities;
}

class SyncRemoteDatasource {
  SyncRemoteDatasource({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 4),
                receiveTimeout: const Duration(seconds: 10),
              ),
            );

  final Dio _dio;

  Future<SyncPushRemoteResponse> pushBatch({
    required String apiBaseUrl,
    required String accessToken,
    required String deviceId,
    required List<PreparedOutboxChange> changes,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '$apiBaseUrl/api/sync/push',
      data: {
        'deviceId': deviceId,
        'changes': changes.map((c) => c.toPushJson()).toList(),
      },
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );

    final body = response.data ?? const <String, dynamic>{};
    final serverTs = DateTime.tryParse(
          body['serverTimestampUtc']?.toString() ?? '',
        )?.toUtc() ??
        DateTime.now().toUtc();

    final accepted = (body['acceptedOutboxIds'] as List<dynamic>? ?? const [])
        .map((e) => e.toString())
        .toList();

    final rejected = (body['rejected'] as List<dynamic>? ?? const []).map((e) {
      final map = Map<String, dynamic>.from(e as Map);
      return SyncRejectedDetail(
        outboxId: map['outboxId']?.toString() ?? '',
        entityName: map['entityName']?.toString() ?? '',
        entityId: map['entityId']?.toString() ?? '',
        code: map['code']?.toString() ?? 'SYNC_REJECTED',
        reason: map['reason']?.toString() ?? 'Rechazado por el servidor.',
      );
    }).toList();

    return SyncPushRemoteResponse(
      serverTimestampUtc: serverTs,
      acceptedOutboxIds: accepted,
      rejected: rejected,
    );
  }

  Future<SyncPullRemoteResponse> pullChanges({
    required String apiBaseUrl,
    required String accessToken,
    DateTime? sinceUtc,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '$apiBaseUrl/api/sync/pull',
      queryParameters: sinceUtc != null
          ? {'since': sinceUtc.toUtc().toIso8601String()}
          : null,
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );

    final body = response.data ?? const <String, dynamic>{};
    final serverTs = DateTime.tryParse(
          body['serverTimestampUtc']?.toString() ?? '',
        )?.toUtc() ??
        DateTime.now().toUtc();

    final rawEntities = body['entities'];
    final parsedEntities = <String, List<Map<String, dynamic>>>{};
    if (rawEntities is Map) {
      for (final entry in rawEntities.entries) {
        final tableName = entry.key.toString();
        final list = entry.value is List ? entry.value as List : const [];
        parsedEntities[tableName] = list
            .whereType<Map>()
            .map((m) => Map<String, dynamic>.from(m))
            .toList();
      }
    }

    return SyncPullRemoteResponse(
      serverTimestampUtc: serverTs,
      entities: parsedEntities,
    );
  }
}
