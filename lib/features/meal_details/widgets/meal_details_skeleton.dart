import 'package:flutter/widgets.dart';

import '../../../core/router/routes.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/constants/app_sizes_utils.dart';

class MealDetailsSkeleton extends StatelessWidget {
  const MealDetailsSkeleton({super.key, required this.mealId});

  final String mealId;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Hero(
          tag: Routes.heroTag(mealId),
          child: const Skeleton(height: 260),
        ),
        const Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Skeleton(width: 220, height: 28, radius: AppRadius.sm),
              SizedBox(height: AppSpacing.md),
              Skeleton(width: 160, height: 20, radius: AppRadius.sm),
              SizedBox(height: AppSpacing.xl),
              Skeleton(height: 56, radius: AppRadius.sm),
              SizedBox(height: AppSpacing.md),
              Skeleton(height: 56, radius: AppRadius.sm),
              SizedBox(height: AppSpacing.md),
              Skeleton(height: 56, radius: AppRadius.sm),
            ],
          ),
        ),
      ],
    );
  }
}
