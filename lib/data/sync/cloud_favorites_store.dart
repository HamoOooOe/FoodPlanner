import '../../domain/models/meal.dart';

export 'firestore_favorites_store.dart';
export 'in_memory_favorites_store.dart';
export 'sync_constants.dart';
export 'unavailable_favorites_store.dart';

/// Remote copy of a user's favorites (Firestore: `users/{uid}/favorites/{mealId}`).
abstract class CloudFavoritesStore {
  Future<Set<String>> listIds(String uid);
  Future<List<Meal>> fetchAll(String uid);

  /// Applies upserts and deletes in batches of at most [batchLimit] ops.
  Future<void> applyChanges(
    String uid, {
    List<Meal> upserts = const [],
    List<String> deletes = const [],
  });
}
