import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes_utils.dart';
import '../../../core/widgets/app_search_field.dart';

class MealListSearchBar extends StatelessWidget {
  const MealListSearchBar({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      child: AppSearchField(
        hint: 'Search these meals',
        onChanged: onChanged,
      ),
    );
  }
}