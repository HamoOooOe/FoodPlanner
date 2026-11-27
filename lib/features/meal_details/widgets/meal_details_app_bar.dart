import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../domain/models/meal.dart';
import '../../favorites/favorite_toggle_button.dart';
import '../../../core/constants/app_sizes_utils.dart';

class MealDetailsAppBar extends StatelessWidget {
  const MealDetailsAppBar({super.key, required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverAppBar(
      pinned: true,
      stretch: true,
      expandedHeight: 300,
      backgroundColor: theme.colorScheme.surface,
      iconTheme: const IconThemeData(color: AppColors.onScrim),
      leading: Padding(
        padding: const EdgeInsets.all(AppSpacing.xs),
        child: IconButton.filledTonal(
          style: IconButton.styleFrom(
            backgroundColor: AppColors.scrim.withValues(alpha: 0.35),
            foregroundColor: AppColors.onScrim,
          ),
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back),
          onPressed: () =>
          context.canPop() ? context.pop() : context.go(Routes.home),
        ),
      ),
      actions: [
        FavoriteToggleButton(
          mealId: meal.id,
          meal: meal,
          mealName: meal.name,
          onDark: true,
        ),
        const SizedBox(width: AppSpacing.xs),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: Routes.heroTag(meal.id),
              child: AppNetworkImage(
                AppNetworkImage.sized(meal.thumb, 'large'),
                cacheWidth: 1000,
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.scrim.withValues(alpha: 0.35),
                    AppColors.scrim.withValues(alpha: 0),
                    AppColors.scrim.withValues(alpha: 0.4),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}