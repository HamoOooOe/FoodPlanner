import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:go_router/go_router.dart';

import '../core/auth/auth_cubit.dart';
import '../core/connectivity/connectivity_cubit.dart';
import '../core/constants/app_sizes_utils.dart';
import '../core/router/app_router.dart';
import '../core/router/routes.dart';
import '../core/theme/app_theme.dart';
import 'app_dependencies.dart';
import 'app_notification_handler.dart';
import 'app_providers.dart';

class FoodPlannerApp extends StatefulWidget {
  const FoodPlannerApp({
    super.key,
    required this.deps,
    this.initialLocation = Routes.splash,
  });

  final AppDependencies deps;
  final String initialLocation;

  @override
  State<FoodPlannerApp> createState() => _FoodPlannerAppState();
}

class _FoodPlannerAppState extends State<FoodPlannerApp> {
  late final AuthCubit _auth = AuthCubit(widget.deps.auth);
  late final ConnectivityCubit _connectivity = ConnectivityCubit(
    widget.deps.connectivity,
  );
  late final GoRouter _router = AppRouter.create(
    _auth,
    initialLocation: widget.initialLocation,
    videoBuilder: widget.deps.videoBuilder,
  );

  @override
  void initState() {
    super.initState();
    AppNotificationHandler.setup(
      helper: widget.deps.notifications,
      router: _router,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _auth.close();
    _connectivity.close();
    for (final d in widget.deps.disposables) {
      d();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppProviders(
      deps: widget.deps,
      authCubit: _auth,
      connectivityCubit: _connectivity,
      child: ScreenUtilPlusInit(
        designSize: const Size(
          AppSizesUtils.designWidth,
          AppSizesUtils.designHeight,
        ),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => MaterialApp.router(
          title: 'Food Planner',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(useGoogleFonts: widget.deps.useGoogleFonts),
          darkTheme: AppTheme.dark(useGoogleFonts: widget.deps.useGoogleFonts),
          routerConfig: _router,
        ),
      ),
    );
  }
}
