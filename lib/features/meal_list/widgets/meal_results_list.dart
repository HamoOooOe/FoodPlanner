import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/fade_up.dart';
import '../../../core/widgets/meal_card.dart';
import '../../../core/widgets/states.dart';
import '../../../domain/models/meal_summary.dart';

class MealResultsList extends StatelessWidget {
  const MealResultsList({
    super.key,
    required this.meals,
    required this.appliedQuery,
  });

  final List<MealSummary> meals;
  final String appliedQuery;

  @override
  Widget build(BuildContext context) {
    if (meals.isEmpty) {
      return EmptyState(
        title: 'No results',
        message: 'Nothing matches "${appliedQuery.trim()}".',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      itemCount: meals.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, i) {
        final meal = meals[i];
        return FadeUp(
          delay: Duration(milliseconds: 40 * (i % 6)),
          child: MealCard(
            meal: meal,
            onTap: () => context.push(Routes.mealPath(meal.id)),
          ),
        );
      },
    );
  }
}