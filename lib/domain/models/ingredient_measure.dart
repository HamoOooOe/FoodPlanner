/// Pure Dart domain model representing an ingredient with its corresponding measure.
class IngredientMeasure {
  const IngredientMeasure({
    required this.name,
    required this.measure,
    this.imageUrl,
  });

  final String name;
  final String measure;
  final String? imageUrl;

  /// Default thumbnail URL from TheMealDB ingredient images if [imageUrl] is null.
  String get effectiveImageUrl =>
      imageUrl ??
      'https://www.themealdb.com/images/ingredients/${Uri.encodeComponent(name)}-Small.png';

  IngredientMeasure copyWith({
    String? name,
    String? measure,
    String? imageUrl,
  }) {
    return IngredientMeasure(
      name: name ?? this.name,
      measure: measure ?? this.measure,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IngredientMeasure &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          measure == other.measure &&
          imageUrl == other.imageUrl;

  @override
  int get hashCode => Object.hash(name, measure, imageUrl);

  @override
  String toString() =>
      'IngredientMeasure(name: $name, measure: $measure, imageUrl: $imageUrl)';
}
