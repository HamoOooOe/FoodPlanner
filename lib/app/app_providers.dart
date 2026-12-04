import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/auth/auth_cubit.dart';
import '../core/auth/logout_flow.dart';
import '../core/clock.dart';
import '../core/connectivity/connectivity_cubit.dart';
import '../core/prefs/preference_manager.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/favorites_repository.dart';
import '../domain/repositories/meal_repository.dart';
import '../domain/repositories/planner_repository.dart';
import '../domain/repositories/sync_repository.dart';
import '../domain/services/reminder_service.dart';
import '../features/favorites/favorites_cubit.dart';
import '../features/profile/avatar_cubit.dart';
import '../features/reminders/bloc/reminder_cubit.dart';
import '../features/search/cubit/search_cubit.dart';
import '../features/sync/sync_cubit.dart';
import 'app_dependencies.dart';

/// Injects all repository dependencies and top-level Bloc/Cubits
/// into the widget tree.
class AppProviders extends StatelessWidget {
  const AppProviders({
    super.key,
    required this.deps,
    required this.authCubit,
    required this.connectivityCubit,
    required this.child,
  });

  final AppDependencies deps;
  final AuthCubit authCubit;
  final ConnectivityCubit connectivityCubit;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<PreferenceManager>.value(value: deps.prefManager),
        RepositoryProvider<Clock>.value(value: deps.clock),
        RepositoryProvider<AuthRepository>.value(value: deps.auth),
        RepositoryProvider<MealRepository>.value(value: deps.meals),
        RepositoryProvider<FavoritesRepository>.value(value: deps.favorites),
        RepositoryProvider<PlannerRepository>.value(value: deps.planner),
        RepositoryProvider<SyncRepository>.value(value: deps.sync),
        RepositoryProvider<ReminderService>.value(value: deps.reminders),
        RepositoryProvider<NotificationPermission>.value(
          value: deps.permission,
        ),
        RepositoryProvider<LogoutFlow>.value(value: deps.logout),
        RepositoryProvider<AreaCatalog>.value(value: deps.areaCatalog),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthCubit>.value(value: authCubit),
          BlocProvider<ConnectivityCubit>.value(value: connectivityCubit),
          BlocProvider(create: (_) => AvatarCubit(deps.auth, deps.avatarStore)),
          BlocProvider(
            create: (_) => FavoritesCubit(deps.favorites, deps.auth),
          ),
          BlocProvider(
            create: (_) => SyncCubit(
              auth: deps.auth,
              sync: deps.sync,
              favorites: deps.favorites,
              connectivity: connectivityCubit,
            ),
          ),
        ],
        child: child,
      ),
    );
  }
}
