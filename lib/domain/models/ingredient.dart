import 'package:equatable/equatable.dart';

import '../../core/constants/meal_constants.dart';

/// One ingredient line of a meal (name + optional measure).
class Ingredient extends Equatable {
  const Ingredient({required this.name, this.measure = ''});

  final String name;
  final String measure;

  /// Image variants: `''` (full), `small`, `medium`, `large`.
  /// Names use underscores for spaces and keep their original casing.
  String imageUrl({String size = 'small'}) {
    final file = name.trim().replaceAll(' ', '_');
    final suffix = size.isEmpty ? '' : '-$size';
    return '${MealConstants.mealDbImages}/ingredients/${Uri.encodeComponent(file)}$suffix.png';
  }

  Map<String, dynamic> toJson() => {'name': name, 'measure': measure};

  factory Ingredient.fromJson(Map<String, dynamic> json) => Ingredient(
    name: (json['name'] ?? '') as String,
    measure: (json['measure'] ?? '') as String,
  );

  @override
  List<Object?> get props => [name, measure];
}
