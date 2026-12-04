import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/view_state.dart';
import '../../core/widgets/app_skeletons.dart';
import '../../core/widgets/empty_state.dart';
import '../../domain/repositories/meal_repository.dart';
import 'meal_list_cubit.dart';
import 'widgets/meal_list_error_view.dart';
import 'widgets/meal_list_search_bar.dart';
import 'widgets/meal_results_list.dart';

/// Route `/meals?type=category|area|ingredient&value=...`
class MealListScreen extends StatelessWidget {
  const MealListScreen({super.key, required this.type, required this.value});

  final MealListType type;
  final String value;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (ctx) =>
    MealListCubit(ctx.read<MealRepository>(), type: type, value: value)
      ..load(),
    child: _MealListView(type: type, value: value),
  );
}

class _MealListView extends StatelessWidget {
  const _MealListView({required this.type, required this.value});

  final MealListType type;
  final String value;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MealListCubit>();
    return Scaffold(
      appBar: AppBar(title: Text(type.titleFor(value))),
      body: Column(
        children: [
          MealListSearchBar(onChanged: cubit.setQuery),
          Expanded(
            child: BlocBuilder<MealListCubit, MealListState>(
              builder: (context, state) => switch (state.view) {
                ViewLoading() => const MealListSkeleton(),
                ViewEmpty() => EmptyState(
                  title: 'No meals found',
                  message: 'There are no meals for "$value" yet.',
                ),
                ViewError(:final failure) => MealListErrorView(
                  failureMessage: failure.message,
                  onRetry: cubit.load,
                ),
                ViewData() => MealResultsList(
                  meals: state.visible,
                  appliedQuery: state.applied,
                ),
              },
            ),
          ),
        ],
      ),
    );
  }
}