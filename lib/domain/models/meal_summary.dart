/// Pure Dart domain model representing lightweight meal preview data.
class MealSummary {
  const MealSummary({
    required this.id,
    required this.name,
    required this.thumbnail,
  });

  final String id;
  final String name;
  final String thumbnail;

  MealSummary copyWith({
    String? id,
    String? name,
    String? thumbnail,
  }) {
    return MealSummary(
      id: id ?? this.id,
      name: name ?? this.name,
      thumbnail: thumbnail ?? this.thumbnail,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MealSummary &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          thumbnail == other.thumbnail;

  @override
  int get hashCode => Object.hash(id, name, thumbnail);

  @override
  String toString() =>
      'MealSummary(id: $id, name: $name, thumbnail: $thumbnail)';
}
