import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_planner/core/constants/app_sizes_utils.dart';
import 'package:food_planner/core/widgets/app_search_field.dart';
import 'package:food_planner/features/search/cubit/search_cubit.dart';
import 'package:food_planner/features/search/widgets/search_mode_selector.dart';
import 'package:food_planner/features/search/widgets/search_results_body.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _searchTextController = TextEditingController();

  @override
  void dispose() {
    _searchTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SearchCubit, SearchState>(
      listenWhen: (SearchState previousState, SearchState currentState) {
        return previousState.mode != currentState.mode;
      },
      listener: (BuildContext listenerContext, SearchState currentState) {
        if (_searchTextController.text != currentState.query) {
          _searchTextController.text = currentState.query;
          _searchTextController.selection = TextSelection.collapsed(
            offset: currentState.query.length,
          );
        }
      },
      builder: (BuildContext builderContext, SearchState currentState) {
        final SearchCubit searchCubit = builderContext.read<SearchCubit>();

        return Column(
          children: <Widget>[
            SearchModeSelector(
              selectedMode: currentState.mode,
              onModeChanged: (SearchMode selectedMode) {
                searchCubit.setMode(selectedMode);
              },
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: AppSearchField(
                controller: _searchTextController,
                hint: currentState.mode == SearchMode.categories
                    ? 'Search categories'
                    : currentState.mode == SearchMode.countries
                    ? 'Search countries'
                    : 'Search ingredients',
                onChanged: (String newQuery) {
                  searchCubit.setQuery(newQuery);
                },
              ),
            ),
            Expanded(child: SearchResultsBody(searchState: currentState)),
          ],
        );
      },
    );
  }
}
