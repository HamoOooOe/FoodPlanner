import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_planner/core/router/routes.dart';
import 'package:food_planner/core/constants/app_sizes_utils.dart';
import 'package:food_planner/core/view_state.dart';
import 'package:food_planner/core/widgets/app_skeletons.dart';
import 'package:food_planner/core/widgets/empty_state.dart';
import 'package:food_planner/core/widgets/error_state.dart';
import 'package:food_planner/features/meal_list/meal_list_cubit.dart';
import 'package:food_planner/features/search/cubit/search_cubit.dart';
import 'package:food_planner/features/search/widgets/search_tile.dart';
import 'package:go_router/go_router.dart';

class SearchResultsBody extends StatelessWidget {
  const SearchResultsBody({
    super.key,
    required this.searchState,
  });
  final SearchState searchState;
  @override
  Widget build(BuildContext context) {
    final SearchCubit searchCubit = context.read<SearchCubit>();
    final ViewState<Object?> currentViewState = searchState.current;
    final int columnsCount =
        searchState.mode == SearchMode.categories ? 2 : 3;
    if (currentViewState is ViewLoading) {
      return GridSkeleton(columns: columnsCount);
    }
    if (currentViewState is ViewEmpty) {
      return EmptyState(
        title: 'Nothing here yet',
        message: 'There is nothing to search in this section.',
        actionLabel: 'Reload',
        onAction: () {
          searchCubit.load(searchState.mode, force: true);
        },
      );
    }
    if (currentViewState is ViewError) {
      return ErrorState(
        message: currentViewState.failure.message,
        onRetry: () {
          searchCubit.load(searchState.mode, force: true);
        },
      );
    }
    final List<SearchItem> visibleItems = searchState.visible;
    if (visibleItems.isEmpty) {
      return EmptyState(
        title: 'No results',
        message: 'Nothing matches "${searchState.query.trim()}".',
      );
    }
    return GridView.builder(
      key: PageStorageKey<String>('search-grid-${searchState.mode.name}'),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columnsCount,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
        childAspectRatio:
            searchState.mode == SearchMode.categories ? 1.25 : 0.95,
      ),
      itemCount: visibleItems.length,
      itemBuilder: (BuildContext itemContext, int itemIndex) {
        final SearchItem currentItem = visibleItems[itemIndex];

        return SearchTile(
          searchItem: currentItem,
          searchMode: searchState.mode,
          onTap: () {
            final String mealListType =
                searchState.mode == SearchMode.categories
                    ? MealListType.category.name
                    : searchState.mode == SearchMode.countries
                        ? MealListType.area.name
                        : MealListType.ingredient.name;

            itemContext.push(
              Routes.mealsPath(mealListType, currentItem.name),
            );
          },
        );
      },
    );
  }
}