/// Pure Dart domain model representing a meal planned for a specific day and slot.
class PlannedMeal {
  const PlannedMeal({
    required this.id,
    required this.mealId,
    required this.mealName,
    required this.mealThumbnail,
    required this.date,
    this.mealType = 'Meal',
  });

  final String id;
  final String mealId;
  final String mealName;
  final String mealThumbnail;
  final DateTime date;
  final String mealType;

  PlannedMeal copyWith({
    String? id,
    String? mealId,
    String? mealName,
    String? mealThumbnail,
    DateTime? date,
    String? mealType,
  }) {
    return PlannedMeal(
      id: id ?? this.id,
      mealId: mealId ?? this.mealId,
      mealName: mealName ?? this.mealName,
      mealThumbnail: mealThumbnail ?? this.mealThumbnail,
      date: date ?? this.date,
      mealType: mealType ?? this.mealType,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlannedMeal &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          mealId == other.mealId &&
          mealName == other.mealName &&
          mealThumbnail == other.mealThumbnail &&
          date.year == other.date.year &&
          date.month == other.date.month &&
          date.day == other.date.day &&
          mealType == other.mealType;

  @override
  int get hashCode => Object.hash(
        id,
        mealId,
        mealName,
        mealThumbnail,
        date.year,
        date.month,
        date.day,
        mealType,
      );

  @override
  String toString() =>
      'PlannedMeal(id: $id, mealId: $mealId, mealName: $mealName, date: $date, mealType: $mealType)';
}
