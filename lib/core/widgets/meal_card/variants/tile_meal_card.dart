import 'package:flutter/material.dart';

import '../../../../domain/models/meal.dart';
import '../../../../domain/models/meal_summary.dart';
import '../../../theme/app_theme.dart';
import '../components/card_shell.dart';
import '../components/meal_card_texts.dart';
import '../components/meal_favorite_icon.dart';
import '../components/meal_image.dart';
import '../components/overlay_meal_layout.dart';

class TileMealCard extends StatelessWidget {
  const TileMealCard({
    super.key,
    required this.meal,
    required this.onTap,
    this.fullMeal,
    this.heroEnabled = true,
  });

  final MealSummary meal;
  final VoidCallback onTap;
  final Meal? fullMeal;
  final bool heroEnabled;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      semanticLabel: meal.name,
      onTap: onTap,
      child: OverlayMealLayout(
        image: MealImage(
          meal: meal,
          size: 'medium',
          cacheWidth: 400,
          heroEnabled: heroEnabled,
        ),
        gradientStart: 0.55,
        gradientAlpha: 0.7,
        contentPadding: AppSpacing.sm,
        favoriteOffset: 0,
        favoriteButton: MealFavoriteIcon(
          meal: meal,
          fullMeal: fullMeal,
          onDark: true,
        ),
        bottomContent: TileTitleText(title: meal.name),
      ),
    );
  }
}