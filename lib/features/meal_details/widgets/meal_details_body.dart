import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/models/meal.dart';
import '../../planner/widgets/plan_sheet.dart';
import '../meal_details_cubit.dart';
import 'ingredients_section.dart';
import 'instructions_section.dart';
import 'meal_details_app_bar.dart';
import 'meal_meta_chips.dart';
import 'offline_banner.dart';
import 'video_section.dart';
import '../../../core/constants/app_sizes_utils.dart';

class MealDetailsBody extends StatelessWidget {
  const MealDetailsBody({
    super.key,
    required this.meal,
    required this.state,
    this.videoBuilder,
  });

  final Meal meal;
  final MealDetailsState state;
  final VideoBuilder? videoBuilder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final plan = state.plan;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          MealDetailsAppBar(meal: meal),
          if (state.fromCache) const OfflineBanner(),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverList.list(
              children: [
                Semantics(
                  header: true,
                  child: Text(meal.name, style: theme.textTheme.headlineMedium),
                ),
                const SizedBox(height: AppSpacing.md),
                MealMetaChips(
                  category: meal.category,
                  area: meal.area,
                  areaFlag: state.areaFlag,
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton.tonalIcon(
                  onPressed: () =>
                      openPlanSheet(context, meal: meal, existing: plan),
                  icon: Icon(
                    plan == null
                        ? Icons.calendar_month_outlined
                        : Icons.event_available,
                  ),
                  label: Text(
                    plan == null
                        ? 'Add to calendar'
                        : 'Planned: ${DateFormat('EEE, d MMM').format(plan.day)}',
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                const _SectionTitle('Ingredients'),
                const SizedBox(height: AppSpacing.sm),
                IngredientsSection(ingredients: meal.ingredients),
                const SizedBox(height: AppSpacing.xl),
                const _SectionTitle('Instructions'),
                const SizedBox(height: AppSpacing.sm),
                InstructionsSection(steps: state.steps),
                const SizedBox(height: AppSpacing.xl),
                const _SectionTitle('Video'),
                const SizedBox(height: AppSpacing.sm),
                VideoSection(url: meal.youtube, builder: videoBuilder),
                const SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
