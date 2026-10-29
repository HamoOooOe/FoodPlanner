import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/fakes/fakes.dart';
import '../../domain/repositories/repositories.dart';
import '../connectivity/connectivity_status.dart';

/// Dependency-injection entry points (Riverpod providers, no singletons).
///
/// Every provider below currently returns an in-memory fake so all screens can
/// be built and demoed today. When a real implementation lands, its owner
/// changes ONLY the one provider here (small PR, announced in the group chat):
///
/// * [mealRepositoryProvider]      -> Mina  (TheMealDB + cache)
/// * [favoritesRepositoryProvider] -> Mina  (Drift)
/// * [syncRepositoryProvider]      -> Mina  (Firestore)
/// * [authRepositoryProvider]      -> Abd Alrahman (Firebase Auth)
/// * [plannerRepositoryProvider]   -> Youssef (Drift)
/// * [connectivityServiceProvider] -> Youssef (connectivity_plus)
final Provider<MealRepository> mealRepositoryProvider =
    Provider<MealRepository>((Ref ref) => FakeMealRepository());

final Provider<FavoritesRepository> favoritesRepositoryProvider =
    Provider<FavoritesRepository>((Ref ref) {
      final repo = FakeFavoritesRepository();
      ref.onDispose(repo.dispose);
      return repo;
    });

final Provider<PlannerRepository> plannerRepositoryProvider =
    Provider<PlannerRepository>((Ref ref) {
      final repo = FakePlannerRepository();
      ref.onDispose(repo.dispose);
      return repo;
    });

final Provider<AuthRepository> authRepositoryProvider =
    Provider<AuthRepository>((Ref ref) {
      final repo = FakeAuthRepository();
      ref.onDispose(repo.dispose);
      return repo;
    });

final Provider<SyncRepository> syncRepositoryProvider =
    Provider<SyncRepository>((Ref ref) {
      final repo = FakeSyncRepository();
      ref.onDispose(repo.dispose);
      return repo;
    });

final Provider<ConnectivityService> connectivityServiceProvider =
    Provider<ConnectivityService>((Ref ref) {
      final service = FakeConnectivityService();
      ref.onDispose(service.dispose);
      return service;
    });
