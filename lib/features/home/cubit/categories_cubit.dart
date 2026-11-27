import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/view_state.dart';
import '../../../domain/models/meal_category.dart';
import '../../../domain/repositories/meal_repository.dart';

/// Horizontal category row cubit.
class CategoriesCubit extends Cubit<ViewState<List<MealCategory>>> {
  CategoriesCubit(this._meals) : super(const ViewLoading());

  final MealRepository _meals;

  Future<void> load() async {
    emit(const ViewLoading());
    final r = await _meals.categories();
    if (isClosed) return;
    emit(
      r.when(
        ok: (list) => list.isEmpty ? const ViewEmpty() : ViewData(list),
        err: ViewError.new,
      ),
    );
  }
}
