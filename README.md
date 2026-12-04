<h1 align="center">
  Food Planner
</h1>

<p align="center"><b>Discover. Save. Plan.</b></p>

Food Planner is an Android app built with **Flutter** that helps you go from finding a recipe to
cooking it on time. Browse meals from around the world, keep your favorites available offline, back
them up to the cloud, and plan your week with reminders.

The app uses **TheMealDB API** for recipe data and **Firebase** for authentication and cloud backup.

---

## 📥 Download APK

Try Food Planner on your Android device.

[Download Food Planner APK](https://drive.google.com/file/d/1n6oDW7fjgjme4O7j2_u96fFX8pbD2OQF/view?usp=drive_link)

> Note: This APK is provided for testing and demonstration purposes.

---

## ✨ Features

- **Meal of the Day** — A new random recipe every calendar day, kept the same until midnight and
  available offline.
- **Discover Recipes** — Horizontal categories and an infinite-scroll recipe feed.
- **Search** — Browse by **category**, **country**, or **ingredient**. Typing filters the results
  already on screen instantly, with no network call per keystroke.
- **Recipe Details** — Image, category, country, ingredients with photos and quantities, numbered
  steps with expand/collapse, and an embedded YouTube video.
- **Favorites** — Save recipes to a local database and open them with no connection. Removing a
  favorite asks for confirmation.
- **Cloud Backup & Restore** — Favorites are backed up to Firebase and restored when you sign in on a
  new phone.
- **Weekly Planner** — A calendar of planned meals (week starts on Saturday).
- **Reminders** — Get a notification on the day you planned to cook; tapping it opens the recipe.
- **User Authentication** — Email and password, Google Sign-In, or **Guest mode** (guests can browse
  everything; saving favorites and planning need an account).
- **Profile** — Name, email, and a profile picture chosen from your gallery.
- **Offline Support** — Favorites and planned meals work without internet, with an offline banner
  and a friendly retry on errors.
- **Light & Dark Mode** — Follows your device theme.

---

## 🛠️ Tech Stack

| Technology                      | Purpose                                  |
|---------------------------------|------------------------------------------|
| Flutter                         | Cross-platform UI (Material 3)           |
| Dart                            | Programming language                     |
| BLoC / Cubit                    | State management                         |
| MVVM                            | Presentation architecture                |
| Repository Pattern              | Data access abstraction                  |
| go_router                       | Navigation and route guards              |
| Dio                             | HTTP networking                          |
| TheMealDB API                   | Recipe data                              |
| Drift / SQLite                  | Local database (favorites, plans)        |
| Firebase Authentication         | Email and Google sign-in                 |
| Cloud Firestore                 | Favorites backup                         |
| flutter_secure_storage          | Secure session storage                   |
| SharedPreferences               | Local preferences                        |
| WorkManager                     | Background reminder scheduling           |
| Flutter Local Notifications     | Reminder notifications                   |
| Lottie                          | Splash animation                         |
| bloc_test / mocktail            | Unit and widget testing                  |
| Git & GitHub                    | Version control                          |

---

## 🏗️ Architecture

Food Planner follows a layered structure: **Screen → Cubit → Repository → Data source**.
Every screen shows one of four states: Loading, Data, Empty, or Error. Screens never talk to Dio,
Drift, or Firebase directly, so tests run on in-memory fakes without a device or network.

### Project Structure

```text
lib/
├── app/            # Dependency container, providers, root widget
├── core/
│   ├── auth/           # Auth cubit, guest gate, logout flow
│   ├── connectivity/   # Online/offline detection
│   ├── constants/
│   ├── router/         # Routes, navigation shell, redirects
│   ├── theme/
│   └── widgets/        # Shared UI kit (cards, skeletons, states)
│
├── domain/
│   ├── models/         # Meal, Ingredient, PlannedMeal, AppUser...
│   ├── repositories/   # Abstract contracts
│   ├── services/
│   └── fakes/          # In-memory implementations for tests
│
├── data/
│   ├── remote/         # TheMealDB client and parsing
│   ├── local/          # Drift database, tables, DAOs
│   ├── repositories/
│   ├── auth/           # Firebase and local auth backends
│   ├── sync/           # Cloud backup stores
│   └── reminders/      # WorkManager and notifications
│
├── features/
│   ├── auth/  favorites/  home/  meal_details/  meal_list/
│   ├── options/  planner/  profile/  reminders/
│   └── search/  splash/  sync/
│
└── main.dart
```

### Architecture Principles

- **MVVM with Cubit:** Each screen has a Cubit that exposes immutable state.
- **Repository Pattern:** Abstract contracts in the domain layer, implementations in the data layer.
- **Dependency Injection:** Constructor injection with `RepositoryProvider` and `BlocProvider`.
- **Offline First:** Favorites store a full recipe snapshot so details work without internet.
- **Privacy by Default:** Local data is scoped per user, and Firestore rules let each user reach only
  their own data. Guests never reach the cloud.
- **Feature-Based Structure:** Related code stays together.

---

## 📱 Screenshots

|            Home             |                    Search                     |                    Countries                    |                    Ingredients                    |
|:---------------------------:|:---------------------------------------------:|:-----------------------------------------------:|:-------------------------------------------------:|
| ![Home](screenshots/home.png) | ![Search](screenshots/search_categories.png) | ![Countries](screenshots/search_countries.png) | ![Ingredients](screenshots/search_ingredients.png) |

|              Favorites              |              Calendar               |              Profile               |
|:-----------------------------------:|:-----------------------------------:|:----------------------------------:|
| ![Favorites](screenshots/favorites.png) | ![Calendar](screenshots/calendar.png) | ![Profile](screenshots/profile.png) |

---

## 🚀 Getting Started

Follow these steps to run Food Planner locally.

### Prerequisites

- Flutter SDK (the project was built with Flutter 3.47.1 / Dart 3.13.1, stable channel)
- Android Studio or VS Code
- An Android emulator or device
- *(Optional)* A Firebase project for sign-in and cloud backup

### 1. Clone the Repository

```bash
git clone https://github.com/nhahub/NHA-5-041.git
```

```bash
cd NHA-5-041
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Firebase *(optional)*

The app also runs **without** Firebase: sign-in falls back to a local development backend, Google
Sign-In reports "not configured", and cloud backup shows a clear message.

To enable Firebase:

1. Create a Firebase project and enable **Email/Password**, **Google**, and **Firestore**.
2. Register the Android app with package name `com.depi.foodplanner.food_planner` and add your
   debug SHA-1 and SHA-256.
3. Download `google-services.json` and place it in `android/app/`.
4. Regenerate `lib/firebase_options.dart` with the FlutterFire CLI if you use your own project.
5. Deploy the included `firestore.rules`.

### 4. Run the Application

```bash
flutter run
```

### 5. Run the Tests

```bash
flutter test
```

---

## 🔐 Configuration & Security

- Firebase configuration files contain public project identifiers, not secrets. Protect your data
  with the included **Firestore security rules**: each user can read and write only
  `users/{uid}/…`, and everything else is denied.
- Passwords are never stored by the app. With Firebase, they are handled by Firebase Authentication.
- The session and guest flag are kept in encrypted secure storage.
- Never commit keystores or `key.properties`; they are listed in `.gitignore`.
- TheMealDB's free test key (`1`) is for development and education. A public store release needs a
  TheMealDB supporter key.

---

## 👥 Team

Developed as part of the **Digital Egypt Pioneers Initiative (DEPI)**.

**Team Members:**

- Abdalrhman Mohmed
- Amr Ramdan
- Mohamed Essam
- Mina Emad
- Youssef Adel

---

## 🙏 Acknowledgements

- [TheMealDB](https://www.themealdb.com/) for providing recipe data.
- [Firebase](https://firebase.google.com/) for authentication and cloud services.
- [Flutter](https://flutter.dev/) for the cross-platform development framework.
- Digital Egypt Pioneers Initiative (DEPI) for the training and project experience.

---

## 📄 Disclaimer

Food Planner is an educational project developed as part of the DEPI training program.

This product uses the TheMealDB API but is not endorsed or certified by TheMealDB.

Recipe data, images, and related content belong to their respective owners and are provided through
TheMealDB.

---

<p align="center">
  Made with ❤️ using Flutter
</p>