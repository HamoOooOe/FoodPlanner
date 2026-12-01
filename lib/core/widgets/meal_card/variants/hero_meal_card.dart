import 'package:flutter/material.dart';

import '../../../../domain/models/meal.dart';
import '../../../../domain/models/meal_summary.dart';
import '../../../theme/app_theme.dart';
import '../components/card_shell.dart';
import '../components/meal_card_texts.dart';
import '../components/meal_favorite_icon.dart';
import '../components/meal_image.dart';
import '../components/overlay_meal_layout.dart';

class HeroMealCard extends StatelessWidget {
  const HeroMealCard({
    super.key,
    required this.meal,
    required this.onTap,
    this.fullMeal,
    this.subtitle,
    this.heroEnabled = true,
  });

  final MealSummary meal;
  final VoidCallback onTap;
  final Meal? fullMeal;
  final String? subtitle;
  final bool heroEnabled;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      semanticLabel: 'Meal of the day: ${meal.name}',
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: OverlayMealLayout(
          image: MealImage(
            meal: meal,
            size: 'large',
            cacheWidth: 900,
            heroEnabled: heroEnabled,
          ),
          gradientStart: 0.4,
          gradientAlpha: 0.75,
          contentPadding: AppSpacing.lg,
          favoriteOffset: AppSpacing.xs,
          favoriteButton: MealFavoriteIcon(
            meal: meal,
            fullMeal: fullMeal,
            onDark: true,
          ),
          bottomContent: HeroTextOverlay(
            title: meal.name,
            subtitle: subtitle,
          ),
        ),
      ),
    );
  }
}