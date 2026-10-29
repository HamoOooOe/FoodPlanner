import '../../core/network/failures.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/meal_repository.dart';
import 'fake_data.dart';

/// In-memory [MealRepository] for UI work, tests and offline development.
class FakeMealRepository implements MealRepository {
  FakeMealRepository({
    this.latency = const Duration(milliseconds: 300),
    this.failWith,
  });

  /// Simulated network latency so loading states are visible.
  final Duration latency;

  /// When set, every call throws this failure (to exercise error states).
  final Failure? failWith;

  Future<T> _respond<T>(T Function() build) async {
    await Future<void>.delayed(latency);
    final failure = failWith;
    if (failure != null) throw failure;
    return build();
  }

  List<MealSummary> _where(bool Function(Meal meal) test) => FakeData.meals
      .where(test)
      .map(FakeData.summaryOf)
      .toList(growable: false);

  @override
  Future<Meal> getMealDetails(String id) => _respond<Meal>(() {
    return FakeData.meals.firstWhere(
      (Meal m) => m.id == id,
      orElse: () => throw const NotFoundFailure(),
    );
  });

  @override
  Future<Meal> getRandomMeal() => _respond<Meal>(
    () => FakeData.meals[DateTime.now().day % FakeData.meals.length],
  );

  @override
  Future<List<MealSummary>> getMealsByCategory(String category) =>
      _respond<List<MealSummary>>(
        () => _where(
          (Meal m) => m.category.toLowerCase() == category.toLowerCase(),
        ),
      );

  @override
  Future<List<MealSummary>> getMealsByArea(String area) =>
      _respond<List<MealSummary>>(
        () => _where((Meal m) => m.area.toLowerCase() == area.toLowerCase()),
      );

  @override
  Future<List<MealSummary>> getMealsByIngredient(String ingredient) =>
      _respond<List<MealSummary>>(
        () => _where(
          (Meal m) => m.ingredients.any(
            (IngredientMeasure i) =>
                i.name.toLowerCase() == ingredient.toLowerCase(),
          ),
        ),
      );

  @override
  Future<List<MealSummary>> searchByLetter(String letter) =>
      _respond<List<MealSummary>>(
        () => _where(
          (Meal m) => m.name.toLowerCase().startsWith(letter.toLowerCase()),
        ),
      );

  @override
  Future<List<MealSummary>> searchByName(String query) =>
      _respond<List<MealSummary>>(
        () => _where(
          (Meal m) => m.name.toLowerCase().contains(query.toLowerCase()),
        ),
      );

  @override
  Future<List<Category>> getCategories() =>
      _respond<List<Category>>(() => FakeData.categories);

  @override
  Future<List<Area>> getAreas() => _respond<List<Area>>(() => FakeData.areas);
}
