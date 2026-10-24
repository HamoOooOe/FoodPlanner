import 'ingredient_measure.dart';

/// Pure Dart domain model representing full meal details.
class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    this.youtubeUrl,
    this.ingredients = const <IngredientMeasure>[],
    this.tags = const <String>[],
  });

  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  final String? youtubeUrl;
  final List<IngredientMeasure> ingredients;
  final List<String> tags;

  Meal copyWith({
    String? id,
    String? name,
    String? category,
    String? area,
    String? instructions,
    String? thumbnail,
    String? youtubeUrl,
    List<IngredientMeasure>? ingredients,
    List<String>? tags,
  }) {
    return Meal(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      area: area ?? this.area,
      instructions: instructions ?? this.instructions,
      thumbnail: thumbnail ?? this.thumbnail,
      youtubeUrl: youtubeUrl ?? this.youtubeUrl,
      ingredients: ingredients ?? this.ingredients,
      tags: tags ?? this.tags,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Meal &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          category == other.category &&
          area == other.area &&
          instructions == other.instructions &&
          thumbnail == other.thumbnail &&
          youtubeUrl == other.youtubeUrl;

  @override
  int get hashCode => Object.hash(
        id,
        name,
        category,
        area,
        instructions,
        thumbnail,
        youtubeUrl,
      );

  @override
  String toString() =>
      'Meal(id: $id, name: $name, category: $category, area: $area, thumbnail: $thumbnail)';
}
