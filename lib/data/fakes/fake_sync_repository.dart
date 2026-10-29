import 'dart:async';

import '../../domain/models/sync_status.dart';
import '../../domain/repositories/sync_repository.dart';

/// In-memory [SyncRepository] that pretends to sync for a moment.
class FakeSyncRepository implements SyncRepository {
  SyncStatus _status = const SyncStatus();
  final StreamController<SyncStatus> _controller =
      StreamController<SyncStatus>.broadcast();

  void _set(SyncStatus status) {
    _status = status;
    _controller.add(status);
  }

  @override
  Stream<SyncStatus> watchSyncStatus() async* {
    yield _status;
    yield* _controller.stream;
  }

  @override
  Future<void> syncAll() async {
    _set(const SyncStatus(isSyncing: true));
    await Future<void>.delayed(const Duration(milliseconds: 600));
    _set(SyncStatus(lastSyncedAt: DateTime.now()));
  }

  @override
  Future<void> syncUp() => syncAll();

  @override
  Future<void> syncDown() => syncAll();

  Future<void> dispose() => _controller.close();
}
