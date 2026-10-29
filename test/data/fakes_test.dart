import 'package:flutter_test/flutter_test.dart';
import 'package:foodplanner/core/network/failures.dart';
import 'package:foodplanner/data/fakes/fakes.dart';
import 'package:foodplanner/domain/models/models.dart';

void main() {
  group('FakeMealRepository', () {
    final repo = FakeMealRepository(latency: Duration.zero);

    test('returns categories and areas', () async {
      expect(await repo.getCategories(), isNotEmpty);
      expect(await repo.getAreas(), isNotEmpty);
    });

    test('searches by first letter, case-insensitive', () async {
      final result = await repo.searchByLetter('b');
      expect(
        result.every((MealSummary m) => m.name.toLowerCase().startsWith('b')),
        isTrue,
      );
      expect(result, isNotEmpty);
    });

    test('unknown id throws NotFoundFailure', () {
      expect(repo.getMealDetails('0'), throwsA(isA<NotFoundFailure>()));
    });

    test('failWith makes every call fail', () {
      final failing = FakeMealRepository(
        latency: Duration.zero,
        failWith: const NetworkFailure(),
      );
      expect(failing.getRandomMeal(), throwsA(isA<NetworkFailure>()));
    });
  });

  group('FakeFavoritesRepository', () {
    test('toggle adds then removes and emits updates', () async {
      final repo = FakeFavoritesRepository();
      final meal = FakeData.summaries.first;

      expect(await repo.isFavorite(meal.id), isFalse);
      await repo.toggleFavorite(meal);
      expect(await repo.isFavorite(meal.id), isTrue);
      expect((await repo.getFavorites()).length, 1);
      await repo.toggleFavorite(meal);
      expect(await repo.getFavorites(), isEmpty);
      await repo.dispose();
    });
  });

  group('FakePlannerRepository', () {
    test('filters by day', () async {
      final repo = FakePlannerRepository();
      final today = DateTime(2026, 11, 2);
      await repo.addMealToPlan(
        PlannedMeal(
          id: 'p1',
          mealId: '1',
          mealName: 'X',
          mealThumbnail: '',
          date: today,
        ),
      );
      expect((await repo.getMealsForDate(today)).length, 1);
      expect(
        await repo.getMealsForDate(today.add(const Duration(days: 1))),
        isEmpty,
      );
      await repo.dispose();
    });
  });

  group('FakeAuthRepository', () {
    test('sign in, sign out, guest', () async {
      final repo = FakeAuthRepository();
      expect(repo.currentUser, isNull);
      await repo.signInWithEmailAndPassword(
        email: 'a@b.com',
        password: '123456',
      );
      expect(repo.currentUser, isNotNull);
      await repo.signOut();
      expect(repo.currentUser, isNull);
      expect((await repo.signInAnonymously()).isAnonymous, isTrue);
      await repo.dispose();
    });

    test('short password is rejected with AuthFailure', () {
      final repo = FakeAuthRepository();
      expect(
        repo.signInWithEmailAndPassword(email: 'a@b.com', password: '1'),
        throwsA(isA<AuthFailure>()),
      );
    });
  });
}
