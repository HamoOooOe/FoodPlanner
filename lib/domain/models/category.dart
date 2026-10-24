/// Pure Dart domain model representing a meal category.
class Category {
  const Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  final String id;
  final String name;
  final String thumbnail;
  final String description;

  Category copyWith({
    String? id,
    String? name,
    String? thumbnail,
    String? description,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      thumbnail: thumbnail ?? this.thumbnail,
      description: description ?? this.description,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Category &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          thumbnail == other.thumbnail &&
          description == other.description;

  @override
  int get hashCode => Object.hash(id, name, thumbnail, description);

  @override
  String toString() =>
      'Category(id: $id, name: $name, thumbnail: $thumbnail)';
}
