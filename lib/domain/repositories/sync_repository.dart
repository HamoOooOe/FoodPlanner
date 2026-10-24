import '../models/sync_status.dart';

/// Abstract contract for synchronizing local Drift data with cloud Firestore.
abstract interface class SyncRepository {
  /// Emits real-time sync progress, last sync time, and error status.
  Stream<SyncStatus> watchSyncStatus();

  /// Executes bidirectional synchronization (up to cloud, down to local).
  Future<void> syncAll();

  /// Pushes local favorites and planner data up to Firestore.
  Future<void> syncUp();

  /// Pulls cloud favorites and planner data down into Drift database.
  Future<void> syncDown();
}
