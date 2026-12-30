# WORKTERMS — Architecture & Project Analysis

## 1. Project snapshot

| Item | Value |
| --- | --- |
| Flutter project root | `worktermsapk/Source-Code` |
| Package name | `workterms` |
| Application ID | `com.workterms.workterms` |
| Flutter / Dart SDK | Flutter 3.47.8 (stable) / Dart 3.13.7 |
| Target platforms | Android (primary) and Web (preview + APK download) |
| Persistence | Offline only — `shared_preferences` (`workterms.*` keys) |
| State management | `provider` (`AuthController`, `LearningController`) |
| Static analysis | `flutter analyze` — no issues |
| Test suite | `flutter test` — all tests passing |

## 2. Dependency review

### Runtime dependencies

| Package | Version | Used by | Notes |
| --- | --- | --- | --- |
| `flutter` | SDK | All UI | Material 3 widgets |
| `provider` | ^6.1.6 | `app.dart`, screens, widgets | `ChangeNotifier` state injection |
| `shared_preferences` | ^2.5.6 | `StorageService`, `AuthService` | Local key/value persistence |
| `crypto` | ^3.0.8 | `AuthService` | Salted HMAC-SHA256 password stretching |
| `web` | ^1.1.2 | `apk_download_web.dart` | Browser-only APK download (conditional import) |

### Development dependencies

| Package | Version | Notes |
| --- | --- | --- |
| `flutter_test` | SDK | Unit + widget tests |
| `flutter_lints` | ^6.0.0 | Recommended Flutter lint set |
| `flutter_launcher_icons` | ^0.14.4 | Generates Android launcher icons from `assets/branding/workterms_icon.png` |

### Issues found

- `cupertino_icons` and `intl` were declared but never imported anywhere in `lib/` or `test/`.
  They were removed to keep the dependency graph minimal and avoid version constraints
  that are not needed.
- `web` is correctly isolated behind a conditional export so Android/VM builds never
  touch `dart:html`/`package:web` browser APIs.
- `pubspec.lock` is committed, which is the right choice for an application (reproducible
  builds).
- Android signing material (`android/key.properties`, `*.jks`, `local.properties`) exists
  on disk but is ignored by `android/.gitignore` and must never be committed. Release
  builds fall back to debug signing when the keystore is absent.
- `pubspec.yaml` declares `assets/branding/` and the Poppins font family; every declared
  asset exists in the repository.
- `intl` removal also removes a common source of transitive version conflicts with
  `flutter_localizations`.

## 3. Problems in the previous layout

1. **Mixed layers** — `lib/` grouped files by *technical type* (`screens/`, `services/`,
   `state/`, `data/`) rather than by feature, so every feature was spread across four
   folders and relative imports (`../../data/...`) were fragile.
2. **Hub-and-spoke coupling** — screens imported `state/` and `data/` through deep
   relative paths; moving any file required edits across the whole tree.
3. **Content mixed with configuration** — all content data (`terms/`, `guide_data`,
   `quiz_data`, etc.) lived directly in `lib/data/` next to models, with no clear
   separation between content sources and persistence services.
4. **Routing outside the app shell** — `core/routing/app_routes.dart` belonged to the
   application composition root, not to generic `core/` utilities.
5. **Undocumented architecture** — `README.md` described features and run commands but
   had no layered/feature-first architecture reference or dependency policy.

## 4. Target architecture (implemented)

The app follows a pragmatic **feature-first clean architecture**: presentation code is
grouped by feature, shared layers are explicit, and dependencies point inward.

```text
lib/
├── main.dart                     Entry point: bindings → SharedPreferences → WorkTermsApp
├── app/
│   ├── app.dart                  Composition root: providers, theme, MaterialApp
│   └── routing/
│       └── app_routes.dart       Named routes + route generation
├── core/                         Cross-cutting, feature-agnostic code
│   ├── theme/                    AppColors, AppTheme (light/dark)
│   ├── utils/                    Validators, APK metadata, conditional download helper
│   └── widgets/                  Reusable widgets (buttons, logo, headers, bookmark, ...)
├── data/                         Data layer
│   ├── models/                   Immutable domain/data models
│   ├── content/                  Offline learning content (glossary, guides, clauses,
│   │                             scenarios, quiz, categories)
│   └── services/                 Local persistence services (StorageService, AuthService)
├── state/                        Application state (ChangeNotifier controllers)
│   ├── auth_controller.dart
│   └── learning_controller.dart
└── features/                     Presentation, grouped by feature
    ├── splash/presentation/
    ├── onboarding/presentation/
    ├── auth/presentation/
    ├── home/presentation/
    ├── glossary/presentation/
    ├── learn/presentation/
    ├── quiz/presentation/
    ├── saved/presentation/
    └── progress/presentation/
```

### Layering rules

- `features/**` may depend on `core/`, `data/` and `state/`.
- `state/` may depend on `data/` and `core/`; it never imports `features/`.
- `data/` may depend on `core/`; it never imports `features/` or `state/`.
- `core/` depends only on Flutter/Dart and third-party packages.
- All internal imports use `package:workterms/...` paths so files can be moved safely.

### Data flow

```text
main.dart
  └─ SharedPreferences
       ├─ StorageService ──► LearningController (bookmarks, mastery, theme, quiz)
       └─ AuthService    ──► AuthController    (local accounts, session, profile)
                                   │
MaterialApp (provider + theme) ────┴──► feature screens / shared widgets
```

All content (glossary terms, guides, clauses, scenarios, quiz) is compiled-in, immutable
data under `data/content/`; no network or database is required, which keeps the app fully
offline and deterministic for tests.

## 5. Configuration & platform verification

- `android/app/build.gradle.kts`: `applicationId`/`namespace` = `com.workterms.workterms`,
  Java/Kotlin 17, explicit `minSdk = 24` to match the documented minimum.
- `android/app/src/main/AndroidManifest.xml`: label `WORKTERMS`, no dangerous permissions,
  `flutterEmbedding` v2.
- `web/index.html` and `web/manifest.json`: title, theme color, icons and description
  match the brand.
- Assets: `assets/branding/workterms_icon.png` and all five Poppins weights are present.
- Tests: `test/data_test.dart`, `test/storage_auth_test.dart`, `test/widget_test.dart`.

## 6. Verification commands

```powershell
flutter pub get
flutter analyze
flutter test
```
