import 'package:flutter/material.dart';

import '../../../core/widgets/app_network_image.dart';
import '../../../domain/models/ingredient.dart';
import 'expandable_list_section.dart';
import '../../../core/constants/app_sizes_utils.dart';

class IngredientsSection extends StatelessWidget {
  const IngredientsSection({super.key, required this.ingredients});

  final List<Ingredient> ingredients;

  @override
  Widget build(BuildContext context) {
    return ExpandableListSection<Ingredient>(
      items: ingredients,
      emptyMessage: 'No ingredients listed.',
      itemBuilder: (context, _, ingredient) =>
          _IngredientRow(ingredient: ingredient),
    );
  }
}

class _IngredientRow extends StatelessWidget {
  const _IngredientRow({required this.ingredient});

  final Ingredient ingredient;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: AppNetworkImage(
              ingredient.imageUrl(),
              fit: BoxFit.contain,
              cacheWidth: 144,
              fallbackIcon: Icons.eco_outlined,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(ingredient.name, style: theme.textTheme.bodyLarge),
          ),
          if (ingredient.measure.isNotEmpty)
            Flexible(
              child: Text(
                ingredient.measure,
                textAlign: TextAlign.end,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
