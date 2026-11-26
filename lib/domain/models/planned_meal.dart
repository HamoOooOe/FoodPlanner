import 'package:equatable/equatable.dart';

import 'meal.dart';

class PlannedMeal extends Equatable {
  const PlannedMeal({
    required this.id,
    required this.meal,
    required this.day,
    this.reminderAt,
  });

  final int id;
  final Meal meal;

  final DateTime day;
  final DateTime? reminderAt;

  @override
  List<Object?> get props => [id, meal, day, reminderAt];
}

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime parseDayKey(String key) {
  final p = key.split('-').map(int.parse).toList();
  return DateTime(p[0], p[1], p[2]);
}

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
