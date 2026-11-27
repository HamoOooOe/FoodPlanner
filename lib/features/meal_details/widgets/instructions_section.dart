import 'package:flutter/material.dart';

import 'expandable_list_section.dart';
import '../../../core/constants/app_sizes_utils.dart';

/// Numbered steps, collapsed to the first four with "See more" / "See less".
class InstructionsSection extends StatelessWidget {
  const InstructionsSection({
    super.key,
    required this.steps,
    this.collapsedCount = 4,
  });

  final List<String> steps;
  final int collapsedCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ExpandableListSection<String>(
      items: steps,
      collapsedCount: collapsedCount,
      emptyMessage: 'No instructions available.',
      itemBuilder: (context, index, step) => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: theme.colorScheme.primaryContainer,
              child: Text(
                '${index + 1}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(step, style: theme.textTheme.bodyLarge)),
          ],
        ),
      ),
    );
  }
}
