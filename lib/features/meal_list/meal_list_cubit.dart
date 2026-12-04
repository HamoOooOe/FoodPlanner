import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/view_state.dart';
import '../../domain/models/meal_summary.dart';
import '../../domain/repositories/meal_repository.dart';

enum MealListType {
  category,
  area,
  ingredient;

  static MealListType? parse(String? value) {
    for (final t in values) {
      if (t.name == value) return t;
    }
    return null;
  }

  String titleFor(String value) => switch (this) {
    MealListType.category => value,
    MealListType.area => '$value cuisine',
    MealListType.ingredient => 'With $value',
  };
}

class MealListState extends Equatable {
  const MealListState({
    this.view = const ViewLoading(),
    this.query = '',
    this.applied = '',
    this.visible = const [],
  });

  final ViewState<List<MealSummary>> view;
  final String query;
  final String applied;

  /// Pre-filtered meals ready for rendering without re-filtering on rebuilds.
  final List<MealSummary> visible;

  MealListState copyWith({
    ViewState<List<MealSummary>>? view,
    String? query,
    String? applied,
    List<MealSummary>? visible,
  }) => MealListState(
    view: view ?? this.view,
    query: query ?? this.query,
    applied: applied ?? this.applied,
    visible: visible ?? this.visible,
  );

  @override
  List<Object?> get props => [view, query, applied, visible];
}

/// One cubit for category, country and ingredient lists. Search on this screen
/// filters only the meals already shown (no network call per keystroke).
class MealListCubit extends Cubit<MealListState> {
  MealListCubit(
      this._meals, {
        required this.type,
        required this.value,
        this.debounce = const Duration(milliseconds: 250),
      }) : super(const MealListState());

  final MealRepository _meals;
  final MealListType type;
  final String value;
  final Duration debounce;
  Timer? _timer;

  Future<void> load() async {
    emit(state.copyWith(view: const ViewLoading(), visible: const []));
    final r = switch (type) {
      MealListType.category => await _meals.byCategory(value),
      MealListType.area => await _meals.byArea(value),
      MealListType.ingredient => await _meals.byIngredient(value),
    };
    if (isClosed) return;
    r.when(
      ok: (meals) {
        if (meals.isEmpty) {
          emit(state.copyWith(view: const ViewEmpty(), visible: const []));
        } else {
          emit(
            state.copyWith(
              view: ViewData(meals),
              visible: _filterMeals(meals, state.applied),
            ),
          );
        }
      },
      err: (failure) => emit(
        state.copyWith(view: ViewError(failure), visible: const []),
      ),
    );
  }

  void setQuery(String text) {
    emit(state.copyWith(query: text));
    _timer?.cancel();
    _timer = Timer(debounce, () {
      if (isClosed) return;
      final currentView = state.view;
      final filtered = currentView is ViewData<List<MealSummary>>
          ? _filterMeals(currentView.data, text)
          : const <MealSummary>[];
      emit(state.copyWith(applied: text, visible: filtered));
    });
  }

  List<MealSummary> _filterMeals(List<MealSummary> meals, String rawQuery) {
    final q = rawQuery.trim().toLowerCase();
    if (q.isEmpty) return meals;
    return meals.where((m) => m.name.toLowerCase().contains(q)).toList();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}