import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/meal.dart';
import '../../../domain/repositories/meal_repository.dart';
import '../../../domain/result.dart';
import 'browse_feed_state.dart';

/// Browse Recipes: infinite scroll over `search.php?f=a` ... `z`, one letter
/// per page (decision D5). Letters without meals are skipped automatically.
class BrowseFeedCubit extends Cubit<BrowseFeedState> {
  BrowseFeedCubit(this._meals, {this.minPerPage = 8})
      : super(const BrowseFeedState());

  static const letters = 'abcdefghijklmnopqrstuvwxyz';

  final MealRepository _meals;
  final int minPerPage;
  int _next = 0;
  bool _busy = false;

  Future<void> refresh() async {
    _next = 0;
    _busy = false;
    emit(const BrowseFeedState());
    await loadMore();
  }

  Future<void> loadMore() async {
    if (_busy || !state.hasMore) return;
    _busy = true;
    final first = state.meals.isEmpty;
    emit(
      state.copyWith(loading: first, loadingMore: !first, clearFailure: true),
    );

    final seen = {for (final m in state.meals) m.id};
    final all = [...state.meals];
    var added = 0;
    while (_next < letters.length && added < minPerPage) {
      final r = await _meals.searchByLetter(letters[_next]);
      if (isClosed) return;
      if (r case Err<List<Meal>>(:final failure)) {
        _busy = false;
        emit(
          state.copyWith(
            meals: all,
            loading: false,
            loadingMore: false,
            failure: failure,
          ),
        );
        return;
      }
      _next++;
      for (final m in r.valueOrNull ?? const <Meal>[]) {
        if (seen.add(m.id)) {
          all.add(m);
          added++;
        }
      }
    }
    _busy = false;
    emit(
      state.copyWith(
        meals: all,
        loading: false,
        loadingMore: false,
        hasMore: _next < letters.length,
      ),
    );
  }
}
