import 'package:flutter/material.dart';

import '../../../../domain/models/meal.dart';
import '../../../../domain/models/meal_summary.dart';
import '../../../theme/app_theme.dart';
import '../components/card_shell.dart';
import '../components/meal_card_texts.dart';
import '../components/meal_favorite_icon.dart';
import '../components/meal_image.dart';

class RowMealCard extends StatelessWidget {
  const RowMealCard({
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
      semanticLabel: meal.name,
      onTap: onTap,
      child: SizedBox(
        height: 84,
        child: Row(
          children: [
            SizedBox(
              width: 84,
              height: 84,
              child: MealImage(
                meal: meal,
                size: 'small',
                cacheWidth: 252,
                heroEnabled: heroEnabled,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: RowTextDetails(
                title: meal.name,
                subtitle: subtitle,
              ),
            ),
            MealFavoriteIcon(
              meal: meal,
              fullMeal: fullMeal,
              onDark: false,
            ),
          ],
        ),
      ),
    );
  }
}