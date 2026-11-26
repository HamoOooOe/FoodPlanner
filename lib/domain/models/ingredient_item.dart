import 'package:equatable/equatable.dart';

import 'ingredient.dart';

/// An ingredient entry in the global ingredient list (search by ingredient).
class IngredientItem extends Equatable {
  const IngredientItem({required this.name, this.description = ''});

  final String name;
  final String description;

  String imageUrl({String size = 'small'}) =>
      Ingredient(name: name).imageUrl(size: size);

  @override
  List<Object?> get props => [name, description];
}
