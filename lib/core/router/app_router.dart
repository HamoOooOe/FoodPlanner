import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/repositories/repositories.dart';
import '../../features/auth/cubit/auth_cubit.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../../features/meal_details/cubit/meal_details_cubit.dart';
import '../../features/meal_details/meal_details_screen.dart';
import '../../features/options/about_screen.dart';
import '../../features/options/cubit/about_cubit.dart';
import '../../features/profile/cubit/profile_cubit.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../theme/theme_gallery_screen.dart';
import '../widgets/placeholder_screen.dart';
import 'app_routes.dart';
import 'app_shell.dart';

/// Builds the app router: a plain [GoRouter], created once in `main.dart`.
///
/// Ownership: Mohamed owns this file. Feature owners only swap the
/// `PlaceholderScreen` of THEIR route for their own screen (tiny PR, merged
/// the same day) - see "Shared files" in the Team Workflow guide.
GoRouter buildRouter({String initialLocation = AppRoutes.splash}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      if (kDebugMode)
        GoRoute(
          path: AppRoutes.themeGallery,
          builder: (BuildContext context, GoRouterState state) =>
              const ThemeGalleryScreen(),
        ),
      GoRoute(
        path: AppRoutes.splash,
        builder: (BuildContext context, GoRouterState state) =>
            const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (BuildContext context, GoRouterState state) =>
            BlocProvider<AuthCubit>(
              create: (BuildContext context) =>
                  AuthCubit(context.read<AuthRepository>()),
              child: const LoginScreen(),
            ),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (BuildContext context, GoRouterState state) =>
            BlocProvider<AuthCubit>(
              create: (BuildContext context) =>
                  AuthCubit(context.read<AuthRepository>()),
              child: const RegisterScreen(),
            ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (
          BuildContext context,
          GoRouterState state,
          StatefulNavigationShell shell,
        ) => AppShell(navigationShell: shell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.home,
                builder: (BuildContext context, GoRouterState state) =>
                    const PlaceholderScreen(
                      title: 'Home',
                      showAppBar: false,
                    ), // Youssef
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.search,
                builder: (BuildContext context, GoRouterState state) =>
                    const PlaceholderScreen(
                      title: 'Search',
                      showAppBar: false,
                    ), // Amr
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.favorites,
                builder: (BuildContext context, GoRouterState state) =>
                    const PlaceholderScreen(
                      title: 'Favorites',
                      showAppBar: false,
                    ), // Mina
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.planner,
                builder: (BuildContext context, GoRouterState state) =>
                    const PlaceholderScreen(
                      title: 'Planner',
                      showAppBar: false,
                    ), // Youssef
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.profile,
                builder: (BuildContext context, GoRouterState state) =>
                    BlocProvider<ProfileCubit>(
                      create: (BuildContext context) =>
                          ProfileCubit(context.read<AuthRepository>())..load(),
                      child: const ProfileScreen(),
                    ), // Mohamed
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        // /meal-list?type=category&value=Beef
        path: AppRoutes.mealList,
        builder: (BuildContext context, GoRouterState state) => PlaceholderScreen(
          title: 'Meals',
          subtitle:
              '${state.uri.queryParameters['type'] ?? ''} ${state.uri.queryParameters['value'] ?? ''}'
                  .trim(), // Amr
        ),
      ),
      GoRoute(
        path: '${AppRoutes.mealDetails}/:id',
        builder: (BuildContext context, GoRouterState state) {
          final String mealId = state.pathParameters['id'] ?? '';
          return BlocProvider<MealDetailsCubit>(
            create: (BuildContext context) =>
                MealDetailsCubit(context.read<MealRepository>())
                  ..loadMeal(mealId),
            child: MealDetailsScreen(mealId: mealId),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.about,
        builder: (BuildContext context, GoRouterState state) =>
            BlocProvider<AboutCubit>(
              create: (BuildContext context) => AboutCubit()..load(),
              child: const AboutScreen(),
            ), // Mohamed
      ),
    ],
  );
}
