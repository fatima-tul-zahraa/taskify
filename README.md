# Taskify

A production-quality Flutter task management app built during Internship Cycle 2 (Weeks 4–6).

## Features

- 🔐 **Firebase Authentication** — Email/Password Sign Up & Sign In
- 🔥 **Firebase Realtime Database** — real-time sync, free tier
- 🧠 **Provider** state management
- 🌐 **REST API integration** with JSONPlaceholder
- ✅ Full **CRUD** for tasks — Add / Edit / Delete / Complete
- 🎨 Material 3 theme + Google Fonts + animations
- 🧱 Clean architecture — models / providers / services / screens / widgets

---

## Project Structure

```
lib/
├── main.dart
├── models/        → TaskModel, UserModel, PostModel
├── providers/     → AuthProvider, TaskProvider
├── services/      → AuthService, DatabaseService, ApiService
├── screens/       → splash, login, signup, home, task, user_list, profile
├── widgets/       → custom_button, custom_textfield, task_tile, loading_widget
└── utils/         → app_theme.dart
```

---

## Getting Started

### Prerequisites
- Flutter SDK ≥ 3.19 — verify with `flutter doctor`
- A Firebase project with Email/Password Auth and Realtime Database enabled

### Installation

```bash
git clone https://github.com/ fatima-tul-zahraa/taskify.git
cd taskify
flutter pub get
```

Add your own `google-services.json` inside `android/app/` (not included for security reasons).

```bash
flutter run
```

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.19+ / Dart 3.3+ |
| Auth & Database | Firebase Auth, Firebase Realtime Database |
| State Management | Provider |
| Networking | http |
| UI | Material 3, Google Fonts, cached_network_image |

---

## Why Provider?

| Solution | Pros | Cons |
|----------|------|------|
| **Provider** ✅ | Simple, officially recommended, low boilerplate | Manual `notifyListeners` |
| Riverpod | Compile-time safe, no BuildContext needed | Steeper learning curve |
| Bloc | Strong separation, scalable | Verbose, more boilerplate |

Provider offers the cleanest balance between simplicity and capability for a project of this scope.

---

## License

MIT — free to use for educational purposes.