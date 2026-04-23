# recruiter_app

The **Recruiter** side of BigUp V3 — a Flutter mobile app for companies hiring talent.

## What This App Covers

- Onboarding & company profile setup
- Job posting and management
- Talent search and filtering
- Candidate pipeline management
- Favourites / shortlisting
- In-app messaging with candidates
- Analytics dashboard
- Notifications & settings

## Setup

See the [root README](../../README.md) for full setup and prerequisites.

Quick start:
```bash
# From project root
cd packages/shared && flutter pub get
cd ../../apps/recruiter_app && flutter pub get
flutter run
```

## Key Folders

```
lib/
├── di/                   # Dependency injection (service_locator.dart)
├── core/                 # App-wide config (router, constants, etc.)
├── features/             # One folder per feature
│   ├── onboarding/       # Sign up / company setup
│   ├── home/             # Main dashboard
│   ├── jobs/             # Post and manage job listings
│   ├── talent_search/    # Search and filter candidates
│   ├── candidates/       # Candidate pipeline / applications
│   ├── favorites/        # Shortlisted candidates
│   ├── messages/         # In-app messaging
│   ├── analytics/        # Hiring analytics
│   ├── notifications/    # Notification centre
│   └── settings/         # App settings
└── main.dart             # App entry point
```

## Connecting to a Real Backend

Open `lib/di/service_locator.dart` and replace each `Mock*Repository()` with a real API-backed implementation. Search for `// TODO(backend):` across the codebase for every integration point.
