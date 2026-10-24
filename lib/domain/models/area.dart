/// Pure Dart domain model representing a culinary area/cuisine origin.
class Area {
  const Area({
    required this.name,
  });

  final String name;

  Area copyWith({
    String? name,
  }) {
    return Area(
      name: name ?? this.name,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Area && runtimeType == other.runtimeType && name == other.name;

  @override
  int get hashCode => name.hashCode;

  @override
  String toString() => 'Area(name: $name)';
}
