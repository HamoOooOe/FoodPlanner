import '../../domain/models/meal.dart';
import '../../domain/result.dart';
import 'cloud_favorites_store.dart';
import 'sync_constants.dart';

/// Used in tests.
class InMemoryFavoritesStore implements CloudFavoritesStore {
  final Map<String, Map<String, Meal>> data = {};
  Failure? failure;
  int batches = 0;

  Map<String, Meal> _of(String uid) => data.putIfAbsent(uid, () => {});

  void _check() {
    if (failure != null) throw failure!;
  }

  @override
  Future<Set<String>> listIds(String uid) async {
    _check();
    return _of(uid).keys.toSet();
  }

  @override
  Future<List<Meal>> fetchAll(String uid) async {
    _check();
    return _of(uid).values.toList();
  }

  @override
  Future<void> applyChanges(
    String uid, {
    List<Meal> upserts = const [],
    List<String> deletes = const [],
  }) async {
    _check();
    final total = upserts.length + deletes.length;
    batches += (total / batchLimit).ceil();
    for (final m in upserts) {
      _of(uid)[m.id] = m;
    }
    for (final id in deletes) {
      _of(uid).remove(id);
    }
  }
}
