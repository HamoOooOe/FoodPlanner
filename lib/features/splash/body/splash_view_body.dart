import 'package:flutter/material.dart';
import 'package:food_planner/core/constants/app_sizes_utils.dart';
import 'package:food_planner/features/splash/widgets/animation_image_splash.dart';
import 'package:food_planner/features/splash/widgets/text_splash_screen.dart';

class SplashViewBody extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Semantics(
        label: 'Food Planner is loading',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimationImageSplash(theme: theme),
            const SizedBox(height: AppSpacing.lg),
            TextSplashScreen(theme: theme),
          ],
        ),
      ),
    );
  }
}
