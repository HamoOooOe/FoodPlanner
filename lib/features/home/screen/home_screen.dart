import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/prefs/preference_manager.dart';
import '../../../domain/repositories/meal_repository.dart';
import '../cubit/browse_feed_cubit.dart';
import '../cubit/categories_cubit.dart';
import '../cubit/meal_of_day_cubit.dart';
import '../view/home_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (ctx) => CategoriesCubit(ctx.read<MealRepository>())..load(),
        ),
        BlocProvider(
          create: (ctx) => MealOfDayCubit(
            ctx.read<MealRepository>(),
            ctx.read<PreferenceManager>(),
          )..load(),
        ),
        BlocProvider(
          create: (ctx) =>
              BrowseFeedCubit(ctx.read<MealRepository>())..loadMore(),
        ),
      ],
      child: const HomeView(),
    );
  }
}
