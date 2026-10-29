# Food Planner Project Architecture & Rules

## Tech Stack & Architecture Pattern
- **Framework:** Flutter & Dart (Material 3)
- **State Management:** flutter_bloc (`Cubit` as ViewModel, `RepositoryProvider` / `BlocProvider` for DI)
- **Architecture:** Feature-First Layered Architecture (MVVM + Repository Pattern)
- **Networking:** Dio + Retrofit
- **Local Database:** Drift
- **Cloud/Auth:** Firebase Auth & Firestore

## Folder Structure Rules
- `lib/core/`: Global utilities, themes, routers, connectivity, and shared UI kit widgets.
- `lib/domain/`: Pure Dart models and abstract repository contracts. Never import data sources or UI here.
- `lib/data/`: Concrete implementations (remote Retrofit clients, Drift DAOs, and repository implementations).
- `lib/features/`: Screen-first modules (`splash`, `auth`, `home`, `search`, `meal_list`, `meal_details`, `favorites`, `planner`, `profile`, `options`, `sync`).

## Strict Coding Laws
1. **Screens must never call Dio, Drift, or Firebase directly.** They talk exclusively to Cubits/ViewModels.
2. **Feature state representation:** Every feature state must explicitly expose: `Loading`, `Data`, `Empty`, or `Error` (with a typed failure).
3. **Dependency Injection:** Use `RepositoryProvider` / `BlocProvider` (composition root in `lib/main.dart`) and constructor injection—strictly **no static singletons**.
4. **Domain Purity:** `lib/domain/` contains pure Dart code. No data source imports, no flutter/UI dependencies.
5. **Strict Analysis:** Strict casts, strict inference, and strict raw types are strictly enforced.
