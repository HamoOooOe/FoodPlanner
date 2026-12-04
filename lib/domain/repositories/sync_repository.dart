import '../models/sync_status.dart';
import '../result.dart';

abstract class SyncRepository {
  Stream<SyncStatus> watchStatus(String userId);
  SyncStatus statusFor(String userId);

  /// Makes the cloud copy equal to the local favorites. Returns count pushed.
  Future<Result<int>> backup(String userId);

  /// Restores from the cloud only when local favorites are empty.
  /// Returns the number of restored favorites (0 if nothing to do).
  Future<Result<int>> restoreIfEmpty(String userId);
}
