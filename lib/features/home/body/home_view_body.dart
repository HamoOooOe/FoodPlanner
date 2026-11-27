import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_sizes_utils.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/section_header.dart';
import '../cubit/browse_feed_cubit.dart';
import '../cubit/categories_cubit.dart';
import '../cubit/meal_of_day_cubit.dart';
import '../widgets/browse_recipes_section.dart';
import '../widgets/category_row_section.dart';
import '../widgets/home_header.dart';
import '../widgets/meal_of_the_day_section.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.extentAfter < 600) {
        context.read<BrowseFeedCubit>().loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    await Future.wait([
      context.read<CategoriesCubit>().load(),
      context.read<MealOfDayCubit>().load(force: true),
      context.read<BrowseFeedCubit>().refresh(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refresh,
      child: CustomScrollView(
        key: const PageStorageKey('home-scroll'),
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: HomeHeader()),
          const SliverToBoxAdapter(child: MealOfTheDaySection()),
          const SliverToBoxAdapter(child: SectionHeader('Categories')),
          const SliverToBoxAdapter(child: CategoryRowSection()),
          const SliverToBoxAdapter(child: SectionHeader('Browse recipes')),
          const BrowseRecipesSection(),
          SliverToBoxAdapter(
            child: SizedBox(height: AppSizesUtils.sizeH(AppSpacing.xxl)),
          ),
        ],
      ),
    );
  }
}
