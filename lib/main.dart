import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'core/connectivity/connectivity_status.dart';
import 'core/router/app_router.dart';
import 'core/router/app_routes.dart';
import 'data/fakes/fakes.dart';
import 'domain/repositories/repositories.dart';

/// Debug only: `flutter run --dart-define=START_ROUTE=/dev/theme-gallery`.
const String _startRoute = String.fromEnvironment('START_ROUTE');

/// Composition root: every dependency is created here and injected with
/// [RepositoryProvider]. Everything below is an in-memory fake for now. When a
/// real implementation lands, its owner changes ONLY their own line(s) here
/// (small PR, announced in the group chat).
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiRepositoryProvider(
      providers: <RepositoryProvider<Object>>[
        // Mina: TheMealDB + cache
        RepositoryProvider<MealRepository>(
          create: (BuildContext context) => FakeMealRepository(),
        ),
        // Mina: Drift
        RepositoryProvider<FavoritesRepository>(
          create: (BuildContext context) => FakeFavoritesRepository(),
          dispose: (FavoritesRepository repo) =>
              (repo as FakeFavoritesRepository).dispose(),
        ),
        // Mina: Firestore
        RepositoryProvider<SyncRepository>(
          create: (BuildContext context) => FakeSyncRepository(),
          dispose: (SyncRepository repo) =>
              (repo as FakeSyncRepository).dispose(),
        ),
        // Abd Alrahman: Firebase Auth
        RepositoryProvider<AuthRepository>(
          create: (BuildContext context) =>
              FakeAuthRepository(initialUser: FakeData.mockUser),
          dispose: (AuthRepository repo) =>
              (repo as FakeAuthRepository).dispose(),
        ),
        // Youssef: Drift
        RepositoryProvider<PlannerRepository>(
          create: (BuildContext context) => FakePlannerRepository(),
          dispose: (PlannerRepository repo) =>
              (repo as FakePlannerRepository).dispose(),
        ),
        // Youssef: connectivity_plus
        RepositoryProvider<ConnectivityService>(
          create: (BuildContext context) => FakeConnectivityService(),
          dispose: (ConnectivityService service) =>
              (service as FakeConnectivityService).dispose(),
        ),
      ],
      child: FoodPlannerApp(
        router: buildRouter(
          initialLocation: kDebugMode && _startRoute.isNotEmpty
              ? _startRoute
              : AppRoutes.splash,
        ),
      ),
    ),
  );
}
