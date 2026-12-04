import '../../domain/models/meal.dart';
import '../../domain/result.dart';
import 'cloud_favorites_store.dart';

/// Used when Firebase is not configured (no `google-services.json`): every
/// call fails honestly so the UI shows "sync not configured" with Retry.
class UnavailableFavoritesStore implements CloudFavoritesStore {
  const UnavailableFavoritesStore();

  static const _failure = Failure.server(
    'Cloud backup is not set up yet (Firebase is not configured).',
  );

  @override
  Future<Set<String>> listIds(String uid) async => throw _failure;

  @override
  Future<List<Meal>> fetchAll(String uid) async => throw _failure;

  @override
  Future<void> applyChanges(
    String uid, {
    List<Meal> upserts = const [],
    List<String> deletes = const [],
  }) async => throw _failure;
}
