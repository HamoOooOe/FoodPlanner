import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/failures.dart';
import '../../../core/state/view_state.dart';
import '../../../domain/models/models.dart';
import '../../../domain/repositories/repositories.dart';

/// TEMPLATE Cubit (ViewModel) - copy this shape for every feature:
///
/// * extends `Cubit<ViewState<T>>`; the initial state is [ViewLoading];
/// * the repository comes in through the constructor (no singletons);
/// * every repository call ends in Data, Empty or Error (typed Failure);
/// * a screen provides it with
///   `BlocProvider(create: (c) => MealOfTheDayCubit(c.read<MealRepository>())..load())`
///   and renders it with `BlocBuilder`.
class MealOfTheDayCubit extends Cubit<ViewState<Meal>> {
  MealOfTheDayCubit(this._repository) : super(const ViewLoading<Meal>());

  final MealRepository _repository;

  Future<void> load() async {
    emit(const ViewLoading<Meal>());
    try {
      emit(ViewData<Meal>(await _repository.getRandomMeal()));
    } on Failure catch (failure) {
      emit(ViewError<Meal>(failure));
    } on Object catch (error) {
      emit(
        ViewError<Meal>(
          UnknownFailure(
            'An unexpected error occurred. Please try again.',
            error,
          ),
        ),
      );
    }
  }
}
