import 'package:flutter/material.dart';
import 'package:food_planner/core/constants/app_sizes_utils.dart';
import 'package:food_planner/features/search/cubit/search_cubit.dart';

class SearchModeSelector extends StatelessWidget {
  const SearchModeSelector({
    super.key,
    required this.selectedMode,
    required this.onModeChanged,
  });

  final SearchMode selectedMode;
  final ValueChanged<SearchMode> onModeChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        0,
      ),
      child: SizedBox(
        width: double.infinity,
        child: SegmentedButton<SearchMode>(
          showSelectedIcon: false,
          segments: const <ButtonSegment<SearchMode>>[
            ButtonSegment<SearchMode>(
              value: SearchMode.categories,
              label: Text('Categories'),
            ),
            ButtonSegment<SearchMode>(
              value: SearchMode.countries,
              label: Text('Countries'),
            ),
            ButtonSegment<SearchMode>(
              value: SearchMode.ingredients,
              label: Text('Ingredients'),
            ),
          ],
          selected: <SearchMode>{selectedMode},
          onSelectionChanged: (Set<SearchMode> selectedModesSet) {
            onModeChanged(selectedModesSet.first);
          },
        ),
      ),
    );
  }
}