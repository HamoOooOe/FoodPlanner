import 'dart:convert';

import 'package:equatable/equatable.dart';

import 'ingredient.dart';
import 'meal_summary.dart';

/// Full meal as returned by lookup / random / search.
class Meal extends Equatable {
  const Meal({
    required this.id,
    required this.name,
    this.thumb = '',
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.youtube = '',
    this.ingredients = const [],
  });

  final String id;
  final String name;
  final String thumb;
  final String category;
  final String area;
  final String instructions;
  final String youtube;
  final List<Ingredient> ingredients;

  MealSummary toSummary() => MealSummary(id: id, name: name, thumb: thumb);

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'thumb': thumb,
    'category': category,
    'area': area,
    'instructions': instructions,
    'youtube': youtube,
    'ingredients': ingredients.map((i) => i.toJson()).toList(),
  };

  String encode() => jsonEncode(toJson());

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
    id: json['id'] as String,
    name: json['name'] as String,
    thumb: (json['thumb'] ?? '') as String,
    category: (json['category'] ?? '') as String,
    area: (json['area'] ?? '') as String,
    instructions: (json['instructions'] ?? '') as String,
    youtube: (json['youtube'] ?? '') as String,
    ingredients: ((json['ingredients'] ?? const []) as List)
        .map((e) => Ingredient.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList(),
  );

  factory Meal.decode(String source) =>
      Meal.fromJson(jsonDecode(source) as Map<String, dynamic>);

  @override
  List<Object?> get props => [
    id,
    name,
    thumb,
    category,
    area,
    instructions,
    youtube,
    ingredients,
  ];
}
