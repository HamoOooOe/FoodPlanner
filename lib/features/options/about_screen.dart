import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/state/view_state.dart';
import '../../core/theme/app_spacing.dart';
import 'cubit/about_cubit.dart';
import 'developers.dart';

/// About: app description, the five developers and roles, the app version
/// and the Lottie credit.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const String description =
      'Food Planner helps you discover recipes from TheMealDB, save favorites '
      'that work offline, back them up to the cloud, and plan your week in an '
      'in-app calendar with reminders.';

  static const String lottieCredit =
      'Splash animation: created for Food Planner.';

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: <Widget>[
          Text('Food Planner', style: theme.textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.xs),
          const _VersionLine(),
          const SizedBox(height: AppSpacing.md),
          const Text(description),
          const SizedBox(height: AppSpacing.xl),
          Text('Developers', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          for (final Developer dev in kDevelopers)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.primaryContainer,
                foregroundColor: theme.colorScheme.onPrimaryContainer,
                child: Text(dev.name[0]),
              ),
              title: Text(dev.name),
              subtitle: Text(dev.role),
            ),
          const SizedBox(height: AppSpacing.lg),
          Text('Credits', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          const Text(lottieCredit),
          const SizedBox(height: AppSpacing.xxs),
          const Text('Recipe data: TheMealDB (themealdb.com).'),
        ],
      ),
    );
  }
}

class _VersionLine extends StatelessWidget {
  const _VersionLine();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AboutCubit, ViewState<String>>(
      builder: (BuildContext context, ViewState<String> state) =>
          switch (state) {
            ViewLoading<String>() => const Text('Version ...'),
            ViewData<String>(:final String data) => Text('Version $data'),
            ViewEmpty<String>() => const Text('Version unknown'),
            ViewError<String>(:final failure) => Text(failure.message),
          },
    );
  }
}
