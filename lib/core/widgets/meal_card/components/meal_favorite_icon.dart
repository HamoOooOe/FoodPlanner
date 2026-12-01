import 'package:flutter/material.dart';

import '../../../../domain/models/meal.dart';
import '../../../../domain/models/meal_summary.dart';
import '../../../../features/favorites/favorite_toggle_button.dart';

class MealFavoriteIcon extends StatelessWidget {
  const MealFavoriteIcon({
    super.key,
    required this.meal,
    required this.fullMeal,
    required this.onDark,
  });

  final MealSummary meal;
  final Meal? fullMeal;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return FavoriteToggleButton(
      mealId: meal.id,
      meal: fullMeal,
      mealName: meal.name,
      onDark: onDark,
    );
  }
}