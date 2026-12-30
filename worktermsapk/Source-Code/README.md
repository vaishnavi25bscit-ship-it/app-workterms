# WORKTERMS (Flutter application)

WORKTERMS — _Understand Your Work, Know Your Rights_ — is an offline-first Flutter
Android app that explains employment terms, employee rights, employer responsibilities
and agreement clauses in plain language.

## Purpose

The app helps job seekers and employees understand offer letters and work agreements
before signing them. It combines a searchable 120-term glossary, guided learning on
employee rights and employer duties, plain-language agreement-clause lessons,
interactive workplace scenarios, a 20-question quiz, bookmarks and a learning-progress
dashboard with local account and profile settings.

> Educational guide only — not legal advice.

## Implemented features (summary)

- Searchable **120-term glossary** across five categories, ranked search, suggestions,
  local search history, category filters and detailed term pages (definition, simple
  explanation, example, importance, key points, related terms).
- Learning modules: 5 employee-rights guides, 5 employer-responsibility guides,
  10 agreement-clause lessons and 10 interactive workplace scenarios.
- 20-question multiple-choice quiz with instant feedback, explanations, results review
  and saved best/last scores.
- Bookmarking and a **Saved** tab for glossary terms, guides and clauses (persisted
  locally). **Government-scheme search, scheme eligibility details and saved schemes are
  not implemented** — this app is an employment-terms guide, not a scheme portal.
- Progress dashboard with module/category mastery, quiz stats and 10 achievements, plus
  profile editing, theme selection, notification preferences and sign-out.
- **Web-only APK download card** on onboarding, login, register, home and Progress/Profile
  screens; it serves `web/downloads/WORKTERMS-v1.0.0-release.apk` when the app is hosted
  in a browser (hidden in the native Android app).
- Full feature analysis and scope note: see `../README.md`.

## Verified application ID

- **Application ID / package:** `com.workterms.workterms`
- **Verified from:** `android/app/build.gradle.kts` (`applicationId` and `namespace`),
  `android/app/src/main/kotlin/com/workterms/workterms/MainActivity.kt` (`package`),
  and the built release APK (`aapt dump badging`).
- **Display name:** WORKTERMS
- **Version:** 1.0.0+1 — minimum SDK 24, target/compile SDK 36

## Project layout

```text
lib/
├── main.dart                    Entry point (bindings, SharedPreferences, app bootstrap)
├── app/
│   ├── app.dart                 Composition root: providers, theme, MaterialApp
│   └── routing/app_routes.dart  Named routes and route transitions
├── core/                        Shared, feature-agnostic code
│   ├── theme/                   AppColors and AppTheme (light/dark)
│   ├── utils/                   Validators, APK metadata and conditional download helper
│   └── widgets/                 Reusable widgets (buttons, logo, headers, bookmark, ...)
├── data/
│   ├── models/                  Immutable data models
│   ├── content/                 Offline glossary, guides, clauses, scenarios, quiz, categories
│   └── services/                AuthService and StorageService (shared_preferences)
├── state/                       AuthController and LearningController (provider)
└── features/                    Feature-first presentation screens
    ├── splash/presentation/
    ├── onboarding/presentation/
    ├── auth/presentation/
    ├── home/presentation/
    ├── glossary/presentation/
    ├── learn/presentation/
    ├── quiz/presentation/
    ├── saved/presentation/
    └── progress/presentation/
test/                            Data, storage/auth and widget tests
web/                             Flutter web shell, manifest and downloads/ (signed APK)
tools/serve_web.js               Local static server for build/web + APK download
```

> Architecture, dependency analysis and layer rules: see [`../ARCHITECTURE.md`](../ARCHITECTURE.md).

## Technical flow

Flutter 3.47.8 / Dart 3.13.7 app using Material 3, `provider` (`AuthController`,
`LearningController`), `shared_preferences` for all local persistence and `crypto` for
salted HMAC-SHA256 password hashing. `main.dart` wires services → `WorkTermsApp` →
`MaterialApp` with named routes. Splash (`/`) → Onboarding → Login/Register → Home shell
(Home, Glossary, Learn, Saved, Progress tabs). Accounts are stored locally as JSON;
bookmarks, mastery, reading progress, history, quiz scores and settings are stored under
`workterms.*` keys. No SQL/NoSQL database or backend exists. The complete step-by-step
navigation, data-key and build-flow documentation is in `../README.md`.

## Run & test

```powershell
flutter pub get
flutter analyze lib test
flutter test
flutter run            # Android device/emulator
flutter run -d chrome --web-port=8080
```

## Local web preview with APK download

```powershell
flutter build web --release
node tools\serve_web.js            # http://localhost:8081
# APK: http://localhost:8081/downloads/WORKTERMS-v1.0.0-release.apk
```

The signed APK is kept at `web/downloads/WORKTERMS-v1.0.0-release.apk` (copied from
`../apk/workterms-1.0.0.apk`). `flutter build web` copies it into `build/web/downloads/`
so the browser download button works from the local server.

## Release APK

```powershell
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`
(copied to `../apk/workterms-1.0.0.apk` for distribution).

Release signing reads `android/key.properties` (git-ignored) with the keystore in
`android/app/`. If that file is missing, Gradle falls back to debug signing so builds
still succeed. Do not commit `key.properties`, `*.jks` or `local.properties`.

The app uses no runtime/dangerous Android permissions; data is stored locally on the
device.
