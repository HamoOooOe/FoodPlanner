import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_planner/domain/repositories/meal_repository.dart';
import 'package:food_planner/features/search/cubit/search_cubit.dart';
import 'package:food_planner/features/search/view/search_view.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key, this.areaCatalog});
  final AreaCatalog? areaCatalog;
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (ctx) => SearchCubit(
      ctx.read<MealRepository>(),
      areaCatalog ?? AssetAreaCatalog(),
    )..load(SearchMode.categories),
    child: const SearchView(),
  );
} 
