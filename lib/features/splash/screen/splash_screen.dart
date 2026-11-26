import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_planner/domain/repositories/auth_repository.dart';
import 'package:food_planner/features/splash/cubit/splash_cubit.dart';
import 'package:food_planner/features/splash/view/splash_view.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (ctx) => SplashCubit(ctx.read<AuthRepository>())..start(),
    child: BlocListener<SplashCubit, String?>(
      listener: (context, route) {
        if (route != null) context.go(route);
      },
      child: const SplashView(),
    ),
  );
}
