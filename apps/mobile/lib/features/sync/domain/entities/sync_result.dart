class SyncRejectedDetail {
  const SyncRejectedDetail({
    required this.outboxId,
    required this.entityName,
    required this.entityId,
    required this.code,
    required this.reason,
  });

  final String outboxId;
  final String entityName;
  final String entityId;
  final String code;
  final String reason;
}

class SyncResult {
  const SyncResult({
    required this.pushedCount,
    required this.pulledCount,
    required this.rejectedCount,
    required this.serverTimestampUtc,
    required this.message,
    this.rejectedDetails = const [],
  });

  final int pushedCount;
  final int pulledCount;
  final int rejectedCount;
  final DateTime serverTimestampUtc;
  final String message;
  final List<SyncRejectedDetail> rejectedDetails;
}

class SyncViewState {
  const SyncViewState({
    this.isSyncing = false,
    this.lastResult,
    this.errorMessage,
  });

  final bool isSyncing;
  final SyncResult? lastResult;
  final String? errorMessage;

  SyncViewState copyWith({
    bool? isSyncing,
    SyncResult? lastResult,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SyncViewState(
      isSyncing: isSyncing ?? this.isSyncing,
      lastResult: lastResult ?? this.lastResult,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
