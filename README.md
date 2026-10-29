# Food Planner

Android app (Flutter / Dart) to discover recipes from [TheMealDB](https://www.themealdb.com/api.php), save favorites that work offline, back them up to Firebase, and plan the week in an in-app calendar with reminders. DEPI graduation project.

## Stack
Flutter (Material 3), flutter_bloc (Cubit as ViewModel + RepositoryProvider DI), go_router, Dio + Retrofit, Drift, Firebase Auth + Firestore.

## Run
```
flutter pub get
flutter run
```
Checks before every PR: `dart format .` , `flutter analyze` , `flutter test`.

## Team
Mohamed (tech lead), Abd Alrahman, Mina, Youssef, Amr.

## Docs
- [CONTRIBUTING.md](CONTRIBUTING.md): branches, PRs, shared-file rules
- [AGENTS.md](AGENTS.md) and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md): architecture and coding rules

> TheMealDB test key `1` is for development and education only; a public release needs a supporter key.
