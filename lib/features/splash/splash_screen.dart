import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_spacing.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/repositories.dart';

/// Splash screen: plays the Lottie animation for at least [duration]
/// (2-3 s), then routes dynamically based on session (Task AB-11):
/// - User logged in (or guest) -> Home
/// - No user -> Login
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.duration = const Duration(milliseconds: 2500),
  });

  /// Minimum time the splash stays on screen before navigating.
  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const String _asset = 'assets/lottie/splash.json';

  late final AnimationController _controller = AnimationController(vsync: this);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.duration, () {
      if (!mounted) return;
      AuthRepository? authRepo;
      try {
        authRepo = context.read<AuthRepository>();
      } catch (_) {
        authRepo = null;
      }
      final UserEntity? user = authRepo?.currentUser;
      if (user != null || authRepo == null) {
        context.go(AppRoutes.home);
      } else {
        context.go(AppRoutes.login);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(
              width: 220,
              height: 220,
              child: Lottie.asset(
                _asset,
                controller: _controller,
                onLoaded: (LottieComposition composition) {
                  _controller
                    ..duration = composition.duration
                    ..forward();
                },
                errorBuilder:
                    (BuildContext context, Object error, StackTrace? stack) =>
                        Icon(
                          Icons.restaurant_menu,
                          size: 88,
                          color: theme.colorScheme.onPrimary,
                        ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Food Planner',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: theme.colorScheme.onPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
