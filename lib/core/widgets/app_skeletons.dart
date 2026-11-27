import 'package:flutter/material.dart';

import '../constants/app_sizes_utils.dart';
import '../theme/app_theme.dart';
import 'skeleton.dart';

class MealListSkeleton extends StatelessWidget {
  const MealListSkeleton({super.key, this.count = 6});

  final int count;

  @override
  Widget build(BuildContext context) => ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(AppSizesUtils.radius(AppSpacing.lg)),
        itemCount: count,
        separatorBuilder: (_, _) =>
            SizedBox(height: AppSizesUtils.sizeH(AppSpacing.md)),
        itemBuilder: (_, _) => Skeleton(
          height: AppSizesUtils.sizeH(84),
          radius: AppSizesUtils.radius(AppRadius.md),
        ),
      );
}

class GridSkeleton extends StatelessWidget {
  const GridSkeleton({super.key, required this.columns, this.count = 12});

  final int columns;
  final int count;

  @override
  Widget build(BuildContext context) => GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(AppSizesUtils.radius(AppSpacing.lg)),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          crossAxisSpacing: AppSizesUtils.sizeW(AppSpacing.md),
          mainAxisSpacing: AppSizesUtils.sizeH(AppSpacing.md),
        ),
        itemCount: count,
        itemBuilder: (_, _) =>
            Skeleton(radius: AppSizesUtils.radius(AppRadius.md)),
      );
}
