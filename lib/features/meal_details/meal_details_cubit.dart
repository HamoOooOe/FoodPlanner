import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/view_state.dart';
import '../../domain/models/meal.dart';
import '../../domain/models/planned_meal.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/repositories/meal_repository.dart';
import '../../domain/repositories/planner_repository.dart';
import '../../domain/result.dart';
import '../search/cubit/search_cubit.dart';
import 'instruction_parser.dart';

class MealDetailsState extends Equatable {
  const MealDetailsState({
    this.view = const ViewLoading(),
    this.fromCache = false,
    this.plan,
    this.steps = const [],
    this.areaFlag,
  });

  final ViewState<Meal> view;

  /// The meal came from the stored favorite because the network failed.
  final bool fromCache;

  /// The signed-in user's plan for this meal, if any.
  final PlannedMeal? plan;

  /// Pre-parsed preparation steps so the UI does not re-parse on rebuilds.
  final List<String> steps;

  /// Resolved country flag emoji matching [Meal.area], if available.
  final String? areaFlag;

  MealDetailsState copyWith({
    ViewState<Meal>? view,
    bool? fromCache,
    PlannedMeal? plan,
    bool clearPlan = false,
    List<String>? steps,
    String? areaFlag,
    bool clearAreaFlag = false,
  }) => MealDetailsState(
    view: view ?? this.view,
    fromCache: fromCache ?? this.fromCache,
    plan: clearPlan ? null : (plan ?? this.plan),
    steps: steps ?? this.steps,
    areaFlag: clearAreaFlag ? null : (areaFlag ?? this.areaFlag),
  );

  @override
  List<Object?> get props => [view, fromCache, plan, steps, areaFlag];
}

/// One cubit per meal id (created with BlocProvider on the Details route).
class MealDetailsCubit extends Cubit<MealDetailsState> {
  MealDetailsCubit({
    required this.mealId,
    required MealRepository meals,
    required FavoritesRepository favorites,
    required PlannerRepository planner,
    required AuthRepository auth,
  }) : _meals = meals,
        _favorites = favorites,
        _planner = planner,
        _auth = auth,
        super(const MealDetailsState());

  final String mealId;
  final MealRepository _meals;
  final FavoritesRepository _favorites;
  final PlannerRepository _planner;
  final AuthRepository _auth;
  StreamSubscription<PlannedMeal?>? _planSub;

  Future<void> load() async {
    emit(state.copyWith(view: const ViewLoading()));
    _watchPlan();
    final r = await _meals.lookup(mealId);
    if (isClosed) return;
    switch (r) {
      case Ok<Meal>(:final value):
        _onMealLoaded(value, fromCache: false);
      case Err<Meal>(:final failure):
      // Offline: a favorite meal is shown from its stored copy.
        final uid = _auth.currentState.uid;
        Meal? stored;
        if (uid != null) {
          for (final m in await _favorites.getAll(uid)) {
            if (m.id == mealId) stored = m;
          }
        }
        if (isClosed) return;
        if (stored != null) {
          _onMealLoaded(stored, fromCache: true);
        } else {
          emit(state.copyWith(view: ViewError(failure)));
        }
    }
  }

  void _onMealLoaded(Meal meal, {required bool fromCache}) {
    final steps = InstructionParser.parse(meal.instructions);
    emit(
      state.copyWith(
        view: ViewData(meal),
        fromCache: fromCache,
        steps: steps,
        clearAreaFlag: true,
      ),
    );
    _loadAreaFlag(meal.area);
  }

  Future<void> _loadAreaFlag(String area) async {
    if (area.isEmpty) return;
    final items = await AssetAreaCatalog().load().catchError(
          (_) => <SearchItem>[],
    );
    if (isClosed) return;
    final flag = items
        .where((i) => i.name == area)
        .map((i) => i.flag)
        .firstOrNull;
    if (flag != null) {
      emit(state.copyWith(areaFlag: flag));
    }
  }

  void _watchPlan() {
    _planSub?.cancel();
    final uid = _auth.currentState.uid;
    if (uid == null) return;
    _planSub = _planner.watchPlanFor(uid, mealId).listen((p) {
      if (!isClosed) emit(state.copyWith(plan: p, clearPlan: p == null));
    });
  }

  @override
  Future<void> close() {
    _planSub?.cancel();
    return super.close();
  }
}