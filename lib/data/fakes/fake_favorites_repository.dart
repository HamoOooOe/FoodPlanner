import 'dart:async';

import '../../domain/models/meal_summary.dart';
import '../../domain/repositories/favorites_repository.dart';

/// In-memory [FavoritesRepository]; state is lost when the app restarts.
class FakeFavoritesRepository implements FavoritesRepository {
  FakeFavoritesRepository({List<MealSummary> initial = const <MealSummary>[]})
    : _items = List<MealSummary>.of(initial);

  final List<MealSummary> _items;
  final StreamController<List<MealSummary>> _controller =
      StreamController<List<MealSummary>>.broadcast();

  List<MealSummary> get _snapshot => List<MealSummary>.unmodifiable(_items);

  void _emit() => _controller.add(_snapshot);

  @override
  Stream<List<MealSummary>> watchFavorites() async* {
    yield _snapshot;
    yield* _controller.stream;
  }

  @override
  Future<List<MealSummary>> getFavorites() async => _snapshot;

  @override
  Future<bool> isFavorite(String mealId) async =>
      _items.any((MealSummary m) => m.id == mealId);

  @override
  Future<void> addFavorite(MealSummary meal) async {
    if (_items.any((MealSummary m) => m.id == meal.id)) return;
    _items.add(meal);
    _emit();
  }

  @override
  Future<void> removeFavorite(String mealId) async {
    _items.removeWhere((MealSummary m) => m.id == mealId);
    _emit();
  }

  @override
  Future<void> toggleFavorite(MealSummary meal) async {
    if (await isFavorite(meal.id)) {
      await removeFavorite(meal.id);
    } else {
      await addFavorite(meal);
    }
  }

  /// Releases the stream controller (call from tests / on RepositoryProvider disposal).
  Future<void> dispose() => _controller.close();
}
