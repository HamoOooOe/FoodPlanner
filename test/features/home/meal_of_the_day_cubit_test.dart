import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodplanner/core/network/failures.dart';
import 'package:foodplanner/core/state/view_state.dart';
import 'package:foodplanner/domain/models/models.dart';
import 'package:foodplanner/domain/repositories/repositories.dart';
import 'package:foodplanner/features/home/cubit/meal_of_the_day_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockMealRepository extends Mock implements MealRepository {}

void main() {
  late _MockMealRepository repository;
  const meal = Meal(
    id: '1',
    name: 'Arrabiata',
    category: 'Pasta',
    area: 'Italian',
    instructions: 'Cook.',
    thumbnail: '',
  );
  const failure = NetworkFailure();

  setUp(() => repository = _MockMealRepository());

  test('starts in Loading', () {
    expect(MealOfTheDayCubit(repository).state, const ViewLoading<Meal>());
  });

  blocTest<MealOfTheDayCubit, ViewState<Meal>>(
    'emits Loading then Data when the repository returns a meal',
    setUp: () =>
        when(() => repository.getRandomMeal()).thenAnswer((_) async => meal),
    build: () => MealOfTheDayCubit(repository),
    act: (MealOfTheDayCubit cubit) => cubit.load(),
    expect: () => <ViewState<Meal>>[
      const ViewLoading<Meal>(),
      const ViewData<Meal>(meal),
    ],
  );

  blocTest<MealOfTheDayCubit, ViewState<Meal>>(
    'emits Loading then Error with the typed Failure',
    setUp: () => when(() => repository.getRandomMeal()).thenThrow(failure),
    build: () => MealOfTheDayCubit(repository),
    act: (MealOfTheDayCubit cubit) => cubit.load(),
    expect: () => <ViewState<Meal>>[
      const ViewLoading<Meal>(),
      const ViewError<Meal>(failure),
    ],
  );

  blocTest<MealOfTheDayCubit, ViewState<Meal>>(
    'wraps unexpected exceptions in UnknownFailure',
    setUp: () =>
        when(() => repository.getRandomMeal()).thenThrow(StateError('boom')),
    build: () => MealOfTheDayCubit(repository),
    act: (MealOfTheDayCubit cubit) => cubit.load(),
    verify: (MealOfTheDayCubit cubit) {
      final state = cubit.state;
      expect(state, isA<ViewError<Meal>>());
      expect((state as ViewError<Meal>).failure, isA<UnknownFailure>());
    },
  );
}
