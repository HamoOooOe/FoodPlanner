/// Pure Dart domain model representing synchronization status.
class SyncStatus {
  const SyncStatus({
    this.isSyncing = false,
    this.lastSyncedAt,
    this.errorMessage,
  });

  final bool isSyncing;
  final DateTime? lastSyncedAt;
  final String? errorMessage;

  bool get hasError => errorMessage != null && errorMessage!.isNotEmpty;

  SyncStatus copyWith({
    bool? isSyncing,
    DateTime? lastSyncedAt,
    String? errorMessage,
  }) {
    return SyncStatus(
      isSyncing: isSyncing ?? this.isSyncing,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SyncStatus &&
          runtimeType == other.runtimeType &&
          isSyncing == other.isSyncing &&
          lastSyncedAt == other.lastSyncedAt &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(isSyncing, lastSyncedAt, errorMessage);

  @override
  String toString() =>
      'SyncStatus(isSyncing: $isSyncing, lastSyncedAt: $lastSyncedAt, errorMessage: $errorMessage)';
}
