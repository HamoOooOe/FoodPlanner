import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/repositories/repositories.dart';
import 'cubit/splash_cubit.dart';
import 'widgets/splash_view.dart';

export 'cubit/splash_cubit.dart';
export 'widgets/splash_view.dart';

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
