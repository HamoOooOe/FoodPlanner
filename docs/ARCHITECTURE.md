# Architecture

Feature-first layered architecture: **UI -> Notifier (ViewModel) -> Repository -> data source**.

```
lib/
  core/      theme, router, di (providers), connectivity, network (failures, endpoints), shared widgets
  domain/    pure Dart models + abstract repository contracts (no Flutter, no data sources)
  data/      implementations: fakes (now), remote (Retrofit/Dio), local (Drift), repositories
  features/  splash, auth, home, search, meal_list, meal_details, favorites, planner, profile, options, sync
```

## Rules
- Screens never call Dio, Drift or Firebase directly; they watch Notifiers.
- Every feature state exposes Loading, Data, Empty or Error (typed `Failure`).
- Dependency injection with Riverpod providers only (`lib/core/di/providers.dart`); no static singletons.
- `lib/domain/` is pure Dart.
- Strict analysis: strict-casts, strict-inference, strict-raw-types.

## Fakes first
All repository providers return in-memory fakes from `lib/data/fakes/` until the real implementation is merged. The owner of a repository swaps only its provider.

| Provider | Owner |
|---|---|
| `mealRepositoryProvider`, `favoritesRepositoryProvider`, `syncRepositoryProvider` | Mina |
| `authRepositoryProvider` | Abd Alrahman |
| `plannerRepositoryProvider`, `connectivityServiceProvider` | Youssef |

## Navigation
`go_router` with a `StatefulShellRoute` for the 5 tabs (Home, Search, Favorites, Planner, Profile). Route names live in `lib/core/router/app_routes.dart`.
