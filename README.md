# BigUp V3 — Flutter Prototype

Two clickable Flutter prototype apps for the BigUp platform — a two-sided job marketplace targeting West Africa and francophone markets.

| App | Who it's for | Description |
|-----|-------------|-------------|
| `talent_app` | Job seekers | Browse jobs, apply, manage profile, psychometry tests |
| `recruiter_app` | Companies | Post jobs, search candidates, manage pipeline, messaging |

---

## Project Structure

```
bigup-v3-prototype/
├── apps/
│   ├── talent_app/         # Talent mobile app (job seekers)
│   └── recruiter_app/      # Recruiter mobile app (companies)
├── packages/
│   └── shared/             # Shared across both apps
│       ├── lib/
│       │   ├── theme/      # Colors, typography, design tokens
│       │   ├── models/     # Data models (Job, User, Candidate, etc.)
│       │   ├── mock/       # Mock data for prototype
│       │   ├── repositories/ # Repository interfaces + mock implementations
│       │   └── widgets/    # Reusable UI components
└── docs/                   # Project documentation
```

---

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.10.4 or higher
- Dart 3.x
- Android Studio **or** VS Code with the Flutter + Dart extensions
- A connected Android/iOS device or emulator

Verify your setup:
```bash
flutter doctor
```

---

## Setup

Run these commands from the project root in order:

```bash
# 1. Install shared package dependencies
cd packages/shared
flutter pub get

# 2. Install Talent app dependencies
cd ../../apps/talent_app
flutter pub get

# 3. Install Recruiter app dependencies
cd ../recruiter_app
flutter pub get
```

---

## Running the Apps

```bash
# Run Talent app
cd apps/talent_app
flutter run

# Run Recruiter app
cd apps/recruiter_app
flutter run
```

To run on a specific device:
```bash
flutter devices          # list connected devices
flutter run -d <device-id>
```

---

## Building an APK (Android)

```bash
cd apps/talent_app
flutter build apk --debug

cd apps/recruiter_app
flutter build apk --debug
```

The APK will be output to `build/app/outputs/flutter-apk/app-debug.apk`.

---

## Architecture

- **State Management:** Provider
- **Routing:** GoRouter
- **Design System:** Centralized in `packages/shared/lib/theme/`
  - `app_colors.dart` — all brand colors
  - `app_theme.dart` — Material theme configuration
- **Data Layer:** Repository pattern
  - All repositories use mock data for the prototype
  - Real API implementations can swap in without touching UI code

---

## Connecting to a Real Backend

This is a prototype — all data is mocked. When you're ready to wire up real APIs:

1. Open `lib/di/service_locator.dart` in either app
2. Replace `Mock*Repository()` with your API-backed implementation
3. Search for `// TODO(backend):` comments in the codebase — these mark every integration point

---

## Shared Package

Both apps depend on `packages/shared` as a local Flutter package. It is referenced in each app's `pubspec.yaml`:

```yaml
dependencies:
  shared:
    path: ../../packages/shared
```

Any change to the shared package is immediately reflected in both apps — no publishing needed.

---

## Documentation

- [Feature Tracker](docs/feature-tracker.md)
