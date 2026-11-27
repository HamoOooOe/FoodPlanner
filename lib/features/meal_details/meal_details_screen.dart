import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/view_state.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_state.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/repositories/meal_repository.dart';
import '../../domain/repositories/planner_repository.dart';
import 'meal_details_cubit.dart';
import 'widgets/meal_details_body.dart';
import 'widgets/meal_details_skeleton.dart';
import 'widgets/video_section.dart';

/// Route `/meal/:id`. The image uses hero tag `meal-hero-<id>`.
class MealDetailsScreen extends StatelessWidget {
  const MealDetailsScreen({super.key, required this.mealId, this.videoBuilder});

  final String mealId;
  final VideoBuilder? videoBuilder;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (ctx) => MealDetailsCubit(
      mealId: mealId,
      meals: ctx.read<MealRepository>(),
      favorites: ctx.read<FavoritesRepository>(),
      planner: ctx.read<PlannerRepository>(),
      auth: ctx.read<AuthRepository>(),
    )..load(),
    child: _DetailsView(mealId: mealId, videoBuilder: videoBuilder),
  );
}

class _DetailsView extends StatelessWidget {
  const _DetailsView({required this.mealId, this.videoBuilder});

  final String mealId;
  final VideoBuilder? videoBuilder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MealDetailsCubit, MealDetailsState>(
      builder: (context, state) => switch (state.view) {
        ViewLoading() => Scaffold(
          appBar: AppBar(),
          body: MealDetailsSkeleton(mealId: mealId),
        ),
        ViewError(:final failure) => Scaffold(
          appBar: AppBar(),
          body: ErrorState(
            message: failure.isEmpty
                ? 'This meal could not be found.'
                : failure.message,
            onRetry: context.read<MealDetailsCubit>().load,
          ),
        ),
        ViewEmpty() => Scaffold(
          appBar: AppBar(),
          body: const EmptyState(title: 'Meal not found'),
        ),
        ViewData(:final data) => MealDetailsBody(
          meal: data,
          state: state,
          videoBuilder: videoBuilder,
        ),
      },
    );
  }
}
