# Food Planner

Android app (Flutter / Dart) to discover recipes from [TheMealDB](https://www.themealdb.com/api.php), save favorites that work offline, back them up to Firebase, and plan the week in an in-app calendar with reminders. DEPI graduation project.

## Stack
Flutter (Material 3), flutter_bloc (Cubit as ViewModel + RepositoryProvider DI), go_router, Dio + Retrofit, Drift, Firebase Auth + Firestore.

## Setup (about 15 minutes)

**Pinned versions** (the same ones CI uses): Flutter **3.47.1** (stable, Dart 3.13.1) and JDK 17.

1. Install [Flutter 3.47.1](https://docs.flutter.dev/install) and Android Studio (Android SDK + an emulator), or use a phone with USB debugging on.
2. Check your setup: `flutter --version` must say 3.47.1, and `flutter doctor` must show no Android errors.
3. Clone the repo and switch to the working branch:
   ```
   git clone https://github.com/HamoOooOe/FoodPlanner.git
   cd FoodPlanner
   git checkout develop
   ```
4. Install packages: `flutter pub get`
5. Start an emulator (or plug in the phone) and run: `flutter run`
6. `android/app/google-services.json` is already in the repo. Your debug SHA-1 and SHA-256 must be registered in the Firebase project for sign-in to work; send them to Mohamed.
7. Never commit secrets: `.env`, `key.properties` and keystores are git-ignored.

Checks before every PR (CI runs the same): `dart format .` , `flutter analyze` , `flutter test`.

### Debug tools
Open the Theme Gallery (every color, text style, spacing and radius, light and dark; debug builds only):
```
flutter run --dart-define=START_ROUTE=/dev/theme-gallery
```

## Team
Mohamed (tech lead), Abd Alrahman, Mina, Youssef, Amr.

## Docs
- [CONTRIBUTING.md](CONTRIBUTING.md): branches, PRs, shared-file rules
- [AGENTS.md](AGENTS.md) and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md): architecture and coding rules

> TheMealDB test key `1` is for development and education only; a public release needs a supporter key.
