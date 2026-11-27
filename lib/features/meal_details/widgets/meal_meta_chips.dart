import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/constants/app_sizes_utils.dart';

class MealMetaChips extends StatelessWidget {
  const MealMetaChips({
    super.key,
    required this.category,
    required this.area,
    this.areaFlag,
  });

  final String category;
  final String area;
  final String? areaFlag;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        if (category.isNotEmpty)
          ActionChip(
            avatar: const Icon(Icons.category_outlined, size: 18),
            label: Text(category),
            onPressed: () =>
                context.push(Routes.mealsPath('category', category)),
          ),
        if (area.isNotEmpty)
          ActionChip(
            avatar: areaFlag != null
                ? Text(areaFlag!)
                : const Icon(Icons.public, size: 18),
            label: Text(area),
            onPressed: () => context.push(Routes.mealsPath('area', area)),
          ),
      ],
    );
  }
}
