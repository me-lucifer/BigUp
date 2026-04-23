# talent_app

The **Talent** side of BigUp V3 — a Flutter mobile app for job seekers.

## What This App Covers

- Onboarding & profile creation
- Job search and filtering
- Job detail and apply flow
- Psychometry / skills assessment (`tests/`)
- Application tracking
- In-app messaging with recruiters
- Community feed
- Payments
- Profile & settings management

## Setup

See the [root README](../../README.md) for full setup and prerequisites.

Quick start:
```bash
# From project root
cd packages/shared && flutter pub get
cd ../../apps/talent_app && flutter pub get
flutter run
```

## Key Folders

```
lib/
├── di/                   # Dependency injection (service_locator.dart)
├── core/                 # App-wide config (router, constants, etc.)
├── features/             # One folder per feature
│   ├── onboarding/       # Sign up / login flow
│   ├── home/             # Main dashboard
│   ├── jobs/             # Job search, detail, apply
│   ├── tests/            # Psychometry assessments
│   ├── messages/         # In-app messaging
│   ├── community/        # Community feed
│   ├── payments/         # Payment flows
│   ├── profile/          # User profile
│   ├── notifications/    # Notification centre
│   └── settings/         # App settings
└── main.dart             # App entry point
```

## Connecting to a Real Backend

Open `lib/di/service_locator.dart` and replace each `Mock*Repository()` with a real API-backed implementation. Search for `// TODO(backend):` across the codebase for every integration point.
