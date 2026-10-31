# Architecture

Feature-first layered architecture: **UI -> Cubit (ViewModel) -> Repository -> data source**.

```
lib/
  core/      theme, router, state (shared `ViewState`), connectivity, network (failures, endpoints), shared widgets
  domain/    pure Dart models + abstract repository contracts (no Flutter, no data sources)
  data/      implementations: fakes (now), remote (Retrofit/Dio), local (Drift), repositories
  features/  splash, auth, home, search, meal_list, meal_details, favorites, planner, profile, options, sync
```

## Rules
- Screens never call Dio, Drift or Firebase directly; they read Cubits with `BlocBuilder`.
- Every feature state exposes Loading, Data, Empty or Error (typed `Failure`).
- Dependency injection with `RepositoryProvider` only (composition root in `lib/main.dart`) and constructor injection; no static singletons.
- `lib/domain/` is pure Dart.
- Strict analysis: strict-casts, strict-inference, strict-raw-types.

## Fakes first
All repositories are in-memory fakes from `lib/data/fakes/`, registered in `lib/main.dart`, until the real implementation is merged. The owner of a repository swaps only its `RepositoryProvider` line.

| Dependency | Owner |
|---|---|
| `MealRepository`, `FavoritesRepository`, `SyncRepository` | Mina |
| `AuthRepository` | Abd Alrahman |
| `PlannerRepository`, `ConnectivityService` | Youssef |

## Navigation
The shell (`lib/core/router/app_shell.dart`) owns the main app bar: the tab title and the Options menu (About, Logout). Tab screens must NOT add their own AppBar. Screens pushed outside the shell (About, meal details) have their own.

`go_router` with a `StatefulShellRoute` for the 5 tabs (Home, Search, Favorites, Planner, Profile). Route names live in `lib/core/router/app_routes.dart`.

## State pattern
Every Cubit extends `Cubit<ViewState<T>>` (`lib/core/state/view_state.dart`): `ViewLoading`, `ViewData`, `ViewEmpty` or `ViewError` (typed `Failure`). The template is `lib/features/home/cubit/meal_of_the_day_cubit.dart` with its `bloc_test` test in `test/features/home/`. Cubits receive repositories through the constructor.
