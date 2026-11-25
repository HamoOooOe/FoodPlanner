import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_planner/core/theme/app_theme.dart';
import 'package:food_planner/domain/repositories/repositories.dart';
import 'package:food_planner/features/splash/bloc/bloc/splash_cubit.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (ctx) => SplashCubit(ctx.read<AuthRepository>())..start(),
    child: BlocListener<SplashCubit, String?>(
      listener: (context, route) {
        if (route != null) context.go(route);
      },
      child: const _SplashView(),
    ),
  );
}

class _SplashView extends StatelessWidget {
  const _SplashView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      body: Center(
        child: Semantics(
          label: 'Food Planner is loading',
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 220,
                height: 220,
                child: Lottie.asset(
                  'assets/lottie/splash.json',
                  animate: !reduceMotion,
                  repeat: true,
                  errorBuilder: (_, _, _) => Icon(
                    Icons.restaurant,
                    size: 96,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Food Planner', style: theme.textTheme.headlineMedium),
            ],
          ),
        ),
      ),
    );
  }
}
