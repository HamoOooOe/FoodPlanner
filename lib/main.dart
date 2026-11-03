import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'core/connectivity/connectivity_status.dart';
import 'core/router/app_router.dart';
import 'core/router/app_routes.dart';
import 'data/fakes/fakes.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/sync_repository_impl.dart';
import 'domain/repositories/repositories.dart';

/// Debug only: `flutter run --dart-define=START_ROUTE=/dev/theme-gallery`.
const String _startRoute = String.fromEnvironment('START_ROUTE');

/// Composition root: every dependency is created here and injected with
/// [RepositoryProvider].
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (error) {
    debugPrint('Firebase initialization: $error');
  }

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
        // Youssef: Drift
        RepositoryProvider<PlannerRepository>(
          create: (BuildContext context) => FakePlannerRepository(),
          dispose: (PlannerRepository repo) =>
              (repo as FakePlannerRepository).dispose(),
        ),
        // Cloud Firestore Synchronization
        RepositoryProvider<SyncRepository>(
          create: (BuildContext context) {
            try {
              if (Firebase.apps.isNotEmpty) {
                return SyncRepositoryImpl(
                  firestore: FirebaseFirestore.instance,
                  auth: FirebaseAuth.instance,
                  favoritesRepository: context.read<FavoritesRepository>(),
                  plannerRepository: context.read<PlannerRepository>(),
                );
              }
            } catch (_) {}
            return FakeSyncRepository();
          },
          dispose: (SyncRepository repo) {
            if (repo is SyncRepositoryImpl) {
              repo.dispose();
            } else if (repo is FakeSyncRepository) {
              repo.dispose();
            }
          },
        ),
        // Abd Alrahman: Firebase Auth
        RepositoryProvider<AuthRepository>(
          create: (BuildContext context) {
            try {
              if (Firebase.apps.isNotEmpty) {
                return AuthRepositoryImpl(firebaseAuth: FirebaseAuth.instance);
              }
            } catch (_) {}
            return FakeAuthRepository(initialUser: FakeData.mockUser);
          },
          dispose: (AuthRepository repo) {
            if (repo is FakeAuthRepository) {
              repo.dispose();
            }
          },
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
