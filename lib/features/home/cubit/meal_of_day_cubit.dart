import 'dart:async';
import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/clock.dart';
import '../../../core/prefs/preference_manager.dart';
import '../../../core/view_state.dart';
import '../../../domain/models/meal.dart';
import '../../../domain/models/planned_meal.dart';
import '../../../domain/repositories/meal_repository.dart';
import '../../../domain/result.dart';

/// One random meal per calendar day. `{date, meal}` is persisted so it stays
/// the same all day, survives restarts and is shown offline from the cache.
class MealOfDayCubit extends Cubit<ViewState<Meal>> {
  MealOfDayCubit(
    this._meals,
    this._prefs, {
    Clock clock = const Clock(),
    bool scheduleRollover = true,
  })  : _clock = clock,
        _scheduleRollover = scheduleRollover,
        super(const ViewLoading());

  static const prefsKey = 'meal_of_the_day';

  final MealRepository _meals;
  final PreferenceManager _prefs;
  final Clock _clock;
  final bool _scheduleRollover;
  Timer? _timer;

  ({String date, Meal meal})? _cached() {
    final raw = _prefs.getString(prefsKey);
    if (raw == null) return null;
    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      return (
        date: json['date'] as String,
        meal: Meal.fromJson(Map<String, dynamic>.from(json['meal'] as Map)),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> load({bool force = false}) async {
    final today = dayKey(_clock.now());
    final cached = _cached();
    if (!force && cached != null && cached.date == today) {
      emit(ViewData(cached.meal));
      _armRollover();
      return;
    }
    emit(const ViewLoading());
    final r = await _meals.random();
    if (isClosed) return;
    switch (r) {
      case Ok<Meal>(:final value):
        await _prefs.setString(
          prefsKey,
          jsonEncode({'date': today, 'meal': value.toJson()}),
        );
        emit(ViewData(value));
      case Err<Meal>(:final failure):
        // Offline with an older cached meal: show it rather than an error.
        emit(cached != null ? ViewData(cached.meal) : ViewError(failure));
    }
    _armRollover();
  }

  void _armRollover() {
    if (!_scheduleRollover) return;
    _timer?.cancel();
    final now = _clock.now();
    final midnight = DateTime(now.year, now.month, now.day + 1);
    _timer = Timer(midnight.difference(now) + const Duration(seconds: 1), load);
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
