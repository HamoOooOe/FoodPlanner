import 'sync_phase.dart';

class SyncStatus {
  const SyncStatus({
    this.phase = SyncPhase.idle,
    this.lastSyncedAt,
    this.message,
    this.pending = false,
  });

  final SyncPhase phase;
  final DateTime? lastSyncedAt;
  final String? message;

  /// True when a change is waiting for connectivity.
  final bool pending;

  SyncStatus copyWith({
    SyncPhase? phase,
    DateTime? lastSyncedAt,
    String? message,
    bool? pending,
    bool clearMessage = false,
  }) => SyncStatus(
    phase: phase ?? this.phase,
    lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    message: clearMessage ? null : (message ?? this.message),
    pending: pending ?? this.pending,
  );
}
