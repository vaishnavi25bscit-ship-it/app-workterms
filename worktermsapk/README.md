# WORKTERMS

**Understand Your Work, Know Your Rights.**

WORKTERMS is a premium, offline-first Flutter Android application that explains employment
terms, employee rights, employer responsibilities and work-agreement clauses in plain
language. It helps job seekers, students and employees read offer letters and employment
documents with confidence before signing.

> **Educational guide only — not legal advice.** Employment rules can vary by employer,
> state and contract. For important disputes, consult a qualified professional.

---

## Table of Contents

- [Application Details](#application-details)
- [Verified Application Package ID](#verified-application-package-id)
- [Overview & Main Purpose](#overview--main-purpose)
- [Features](#features)
- [End Users](#end-users)
- [Frameworks, Tools & Technologies](#frameworks-tools--technologies)
- [Technical Flow](#technical-flow)
- [Installation](#installation)
- [Project Structure](#project-structure)
- [Testing & Verification](#testing--verification)
- [Release APK & Signing](#release-apk--signing)
- [Permissions & Privacy](#permissions--privacy)
- [Scope Clarification](#scope-clarification)

---

## Application Details

| Item | Verified value |
|---|---|
| **Application name** | WORKTERMS |
| **Tagline** | Understand Your Work, Know Your Rights |
| **Application ID / package** | `com.workterms.workterms` |
| **Android display label** | `WORKTERMS` |
| **Version** | `1.0.0` (versionCode `1`, `1.0.0+1`) |
| **Minimum Android SDK** | 24 |
| **Target / compile SDK** | 36 |
| **Platforms configured** | Android (release target) and Web |
| **Framework** | Flutter 3.47.8 stable · Dart 3.13.7 |
| **Release APK** | `apk/workterms-1.0.0.apk` |
| **Flutter build output** | `Source-Code/build/app/outputs/flutter-apk/app-release.apk` |
| **APK SHA-256** | `8B20AA9B27516B00DE744E631A720BB565F6235C5BAFC23E80240695C9B84724` |
| **Data storage** | Local on-device `shared_preferences` (no backend, no SQL database) |
| **License / distribution** | Private project (`publish_to: none`) |

---

## Verified Application Package ID

The application ID `com.workterms.workterms` is **not assumed or generated** — it is verified
from the project configuration and the built release APK:

| Source | Verified value |
|---|---|
| `Source-Code/android/app/build.gradle.kts` → `android.defaultConfig.applicationId` | `com.workterms.workterms` |
| `Source-Code/android/app/build.gradle.kts` → `android.namespace` | `com.workterms.workterms` |
| `Source-Code/android/app/src/main/kotlin/com/workterms/workterms/MainActivity.kt` → `package` | `com.workterms.workterms` |
| Built APK (`aapt dump badging`) → `package: name=` | `com.workterms.workterms` |
| Built APK → launchable activity | `com.workterms.workterms.MainActivity` |
| `Source-Code/android/app/src/main/AndroidManifest.xml` → `android:label` | `WORKTERMS` |

---

## Overview & Main Purpose

Employment documents are often dense, legalistic and full of jargon. WORKTERMS turns that
language into short, clear explanations, practical examples and real workplace scenarios.
The app opens with an animated branded splash screen and a three-page onboarding
introduction, then guides the learner through a local account, a searchable glossary,
structured learning modules, interactive practice, bookmarks and a progress dashboard.

The **main purpose** of WORKTERMS is to make workplace rights and agreement terms **easy to
understand, easy to revisit and easy to practise**, so people can make informed decisions
about salaries, probation, notice periods, working hours, leave, termination and other
everyday employment matters.

The visual identity is a premium navy, white and gold theme with responsive layouts for
phones and larger screens, bundled fonts and local storage, so all core learning content
works without an internet connection.

---

## Features

### 1. Splash & onboarding

- Always-on animated splash screen (~3.3 seconds) with custom-painted brand backdrop,
  logo, orbit/glow effects and the tagline *"Understand Your Work, Know Your Rights"*.
- Three illustrated onboarding pages covering welcome, employee rights and employer
  responsibilities, with swipe navigation, **Next**, **Previous page**, **Skip** and
  **Get Started**.
- **Get Started**/**Skip** routes to Home when a local session is active, otherwise to
  Login.

### 2. Local accounts, profile & settings

- Local registration with name, email, password and confirm-password validation.
- Password rules: 8–72 characters with uppercase, lowercase and a number; includes a
  strength meter.
- Privacy-first credentials: random 16-byte salt per account and 12,000-round HMAC-SHA256
  password stretching; plaintext passwords are never stored.
- Normalized, case-insensitive emails with duplicate-account rejection; generic sign-in
  error messages that do not reveal whether an email exists.
- Editable profile (name and email) with validation, duplicate-email blocking and success
  feedback; profile shows initials and member-since date.
- Sign-out confirmation dialog; sign-out clears only the active session.
- Theme selection: **System**, **Light**, **Dark**.
- Notification preference switches: **Daily term reminder**, **Practice reminder**,
  **Progress summary** (stored preferences only; no push/notification permission is used).

### 3. Home dashboard

- Time-aware greeting and learner avatar; avatar opens the Progress/Profile tab.
- Quick light/dark theme toggle.
- Hero card with learning statistics and a glossary search call-to-action.
- Search shortcut and popular-term chips.
- **Term of the day** — deterministic daily pick from featured terms.
- Responsive grid of all five categories with term counts and mastery bars.
- **Recently viewed** terms shelf (up to 12 unique terms, newest first).
- Quick-learning tiles for Employee Rights, Employer Responsibilities, Agreement Clauses,
  Real-life Scenarios and the Knowledge Quiz.
- Responsive shell: five-tab bottom navigation on phones, 232 px side rail at widths
  ≥1024 px, and Android back on non-Home tabs returns to Home.

### 4. Searchable glossary with category filtering

- **113 unique plain-language employment terms** across **5 categories**:

| Category ID | Category | Terms |
|---|---|---|
| `contracts` | Contracts | 23 |
| `salary` | Salary & Benefits | 23 |
| `rights` | Rights & Entitlements | 23 |
| `policies` | Policies & Conduct | 22 |
| `termination` | Termination & Exit | 22 |

- **Ranked search** across term titles, tags, simple explanations, definitions and examples.
  Multi-word queries require every token to match and results are sorted by relevance
  (exact title → title prefix → word prefix → title word boundary → tag → simple
  explanation → definition/example → alphabetical).
- **Suggestions:** up to five term-title suggestions while typing with the field focused.
- **Search history:** locally persisted, case-insensitively de-duplicated, newest first,
  capped at 8 entries; individual removal and clear-all supported.
- **Category filtering:** horizontal strip with **All** and the five categories; search
  results are narrowed when a category is active.
- **Reset** clears the query and category filter.
- **No-results state** with a clear/reset action and suggested terms.
- **Term detail page** shows definition, simple explanation, practical example, why it
  matters, key points, tappable related-term chips, bookmark toggle, and a **Mark as
  understood / Mastered** action.
- Viewing a term records it in **Recently viewed**; invalid IDs show a **Term not found**
  screen with a back action.
- All related-term references across the 113 terms are validated by automated tests.

### 5. Learning modules

The **Learn** tab contains four sections plus a quiz banner and per-section progress bars:

| Module | Content | Detail page |
|---|---|---|
| **Employee Rights** | 5 guides (fair wages, working hours, leave, workplace safety, dignity at work) | Simple summary, 5 key points, practical example, disclaimer, bookmark, automatic **Marked as read** |
| **Employer Responsibilities** | 5 guides (timely salary, safe workplace, statutory benefits, fair treatment, transparent communication) | Same guide format with employer-duty wording and separate read tracking |
| **Agreement Clauses** | 10 clause lessons | Simple meaning, example clause, key points to check, **Watch out for** warning, related glossary term link, bookmark, automatic read tracking |
| **Real-life Scenarios** | 10 interactive workplace situations | Situation, question, multiple-choice options, correctness feedback, best answer, explanation, takeaway, related-term chips; correct completion persisted |

- Scenarios mark themselves **Completed** only when the learner selects the best choice;
  wrong answers explain why and offer **Try Again**.
- Invalid guide/clause/scenario IDs show a friendly not-found screen with a **Go back**
  action.
- The quiz banner shows best score, last score and attempt count with **Start Quiz** /
  **Try Again**.

### 6. Knowledge quiz

- **20 multiple-choice questions**, each with at least two options, a correct answer,
  explanation and optional linked glossary term.
- Live question progress, running correct count and answer selection.
- Instant color-coded feedback with explanation and an optional **Review this term** link.
- Final results screen with score, percentage, performance summary, answer review and
  retake option.
- Best score, last score and attempt count are persisted locally.
- Leaving mid-quiz asks for confirmation; an unfinished attempt is not saved.

### 7. Bookmarking & Saved items

- Bookmark toggles on glossary term cards/detail pages, guide cards/detail pages, clause
  cards/detail pages and inside the Saved tab.
- Three bookmark kinds stored separately (`<termId>`, `guide:<id>`, `clause:<id>`) so IDs
  cannot collide across modules.
- **Saved** tab shows total saved count, filter chips **All / Terms / Rights & Duties /
  Clauses** with live counts, grouped lists, tap-to-open and unbookmark controls.
- Empty states when nothing is saved or a filter has no matches, with shortcuts to
  **Browse glossary** and **Explore learning**.
- Bookmarks persist locally across app restarts.

### 8. Progress dashboard & achievements

- Profile card with name, email, initials and join date.
- Overall completion ring combining mastered terms, guides read, clauses read and
  scenarios solved.
- Statistics: topics done, terms mastered, saved items and best quiz score.
- Quiz card: attempts, best score, last score, best score out of 20 and **Start/Retake**.
- Module completion bars for Employee Rights, Employer Responsibilities, Agreement
  Clauses, Real-life Scenarios and Glossary mastery.
- Category mastery: understood terms out of total for each of the five categories.
- **10 achievements:** First Steps, Term Explorer, Rights Champion, Fair Employer, Clause
  Reader, Scenario Solver, Quiz Starter, High Scorer, Bookmark Collector and Quiz Master,
  with locked/unlocked states and an unlocked count.

### 9. Web preview & APK download

- The app can be built for the browser and served from `http://localhost:8081`.
- A **Download Android APK** card appears on the onboarding, login, registration, home
  and Progress/Profile screens **in the web build only**. It downloads the signed
  `WORKTERMS-v1.0.0-release.apk` (`51.9 MB`, v1.0.0) from `downloads/` next to the web app.
- The button is hidden on the installed Android app and in VM widget tests, so the native
  experience and test suite are unchanged.
- Tapping the card starts a browser download and shows a confirmation snackbar.

### 10. Design & accessibility

- Premium navy/white/gold palette with dark-mode equivalents and bundled **Poppins**
  font family (weights 400–800).
- Responsive layouts using `LayoutBuilder`, constrained content widths and adaptive
  navigation.
- Tooltips/semantic labels on key icon buttons, snackbars for bookmark/profile actions,
  and friendly empty/not-found states.
- Custom app icon and Android adaptive icon configured via `flutter_launcher_icons`.

---

## End Users

| User group | How they use WORKTERMS | How they benefit |
|---|---|---|
| **Students / early-career starters** | Look up internship, stipend, probation, CTC, bond and notice-period terms before accepting an internship or first job; practise with the quiz and scenarios. | Start careers understanding offer letters and workplace expectations instead of signing documents they do not fully understand. |
| **Job seekers** | Search the 120-term glossary, read agreement-clause lessons, compare salary/benefit wording and save terms for quick revision while interviewing. | Ask better questions about salary structure, probation, notice periods and termination before accepting an offer. |
| **Employees / citizens at work** | Read employee-rights and employer-responsibility guides, explore real-life scenarios and track progress in the Progress tab. | Understand everyday workplace protections and fair employer duties, and know what to check when something at work feels unclear. |
| **Workers in small enterprises, including farmers who hire or are hired under written terms** | Use the glossary and clause lessons for basic wage, working-hours, leave and termination terminology. | Gain plain-language awareness of common employment terms. WORKTERMS has no farmer-specific, agriculture-scheme or subsidy content. |
| **Lifelong learners / trainers** | Use the 20-question quiz, achievements, bookmarks and progress dashboard for self-study or guided workplace-awareness sessions. | Learn at their own pace offline and measure progress across modules. |

### User benefits

- **Plain language instead of legal jargon:** every term has a simple explanation,
  definition, practical example, importance note and key points.
- **Learning by doing:** scenarios and quiz feedback turn definitions into practical
  judgement.
- **Fast recall:** ranked search, suggestions, recently viewed, bookmarks and the
  filterable Saved tab make revisiting terms and clauses effortless.
- **Visible progress:** mastery bars, module completion, quiz scores and achievements show
  what has been learned and what to revisit.
- **Private and offline-first:** accounts, bookmarks, progress and settings stay on the
  device; no internet connection or backend account is required.
- **Flexible viewing:** responsive layouts and light/dark/system themes.

---

## Frameworks, Tools & Technologies

| Layer | Technology / tool | How it is used |
|---|---|---|
| App framework | **Flutter 3.47.8 (stable)**, **Dart 3.13.7** | Single codebase compiled to native Android and web. |
| UI toolkit | **Flutter Material 3** | Material widgets, custom animated widgets and page transitions. |
| Typography & branding | **Bundled Poppins font family** (400/500/600/700/800) | Declared in `pubspec.yaml`; no runtime font download. |
| State management | **`provider` `^6.1.6`** | `ChangeNotifierProvider` with `AuthController` and `LearningController`; `watch`, `select` and `read`. |
| Local persistence | **`shared_preferences` `^2.5.6`** | Device key-value storage for accounts, session, bookmarks, progress, history, quiz stats and settings. |
| Cryptography | **`crypto` `^3.0.8`** | Salted, 12,000-round HMAC-SHA256 password stretching. |
| Formatting | **`intl` `^0.20.3`** | Declared in `pubspec.yaml`; no direct imports currently used in `lib/`. |
| Icons | **`cupertino_icons` `^1.0.8`** and Material icons | Standard icon assets. |
| App icon generation | **`flutter_launcher_icons` `^0.14.4`** (dev) | Generates Android launcher/adaptive icons from `assets/branding/workterms_icon.png`. |
| Testing & linting | **`flutter_test`**, **`flutter_lints` `^6.0.0`** | 23 automated tests and static analysis. |
| Android build | **Gradle 9.3.1**, **Android Gradle Plugin 9.1.0**, **Kotlin 2.4.0**, **Java/JVM 17** | Configured in `android/settings.gradle.kts`, Gradle wrapper properties and `android/app/build.gradle.kts`. |
| Android SDK | **compile/target SDK 36**, **minimum SDK 24**, build-tools 36.0.0 | Produces the signed release APK. |
| Release signing | `android/key.properties` + `android/app/workterms-release.jks` | Private release signing config in Gradle with debug fallback when absent. |
| Platforms | **Android** (release target), **Web** | Platform folders for Android and web; no iOS/desktop folders. |

**Not used:** no backend server, REST/GraphQL API, Firebase, SQLite/Room, cloud database,
push-notification service, analytics or ads SDK. The app is fully offline-first.

---

## Technical Flow

### Architecture overview

```text
main.dart
  └─ SharedPreferences.getInstance()
       ├─ StorageService(prefs) ──► LearningController(storage)
       └─ AuthService(prefs)    ──► AuthController(authService)
            └─ WorkTermsApp (MultiProvider)
                 └─ Consumer<LearningController> ──► MaterialApp(themeMode, onGenerateRoute)
```

- **`lib/main.dart`** — initializes Flutter bindings, loads `SharedPreferences`, constructs
  `StorageService`/`AuthService` and calls `runApp(WorkTermsApp(...))`.
- **`lib/app.dart`** — owns the controllers, provides them with `MultiProvider`, rebuilds
  `MaterialApp` when theme mode changes and wires `AppRouter.onGenerateRoute`.
- **`lib/core/`** — theme/palette, named routes, validators and shared widgets.
- **`lib/data/`** — immutable models and static content: 113 terms across five term files,
  5 employee-rights guides, 5 employer-duty guides, 10 clauses, 10 scenarios and 20 quiz
  questions; helper functions for lookups, categories, related terms, term of the day,
  ranked search and suggestions.
- **`lib/state/`** — `AuthController` (session/user/busy/error + auth actions) and
  `LearningController` (bookmarks, mastery, reading/scenario completion, recents, history,
  quiz stats, notification prefs, theme).
- **`lib/services/`** — `AuthService` (local accounts, hashing, session, profile updates,
  logout) and `StorageService` (centralized `SharedPreferences` keys/list helpers).
- **`lib/screens/`** — feature screens grouped into `splash`, `onboarding`, `auth`, `home`,
  `glossary`, `learn`, `quiz`, `saved` and `progress`.

### Step-by-step navigation & application workflow

1. **Launch:** `AppRoutes.splash` (`/`) is the initial route. The animated splash runs its
   entry/ambient animations and after ~3.3 seconds calls
   `pushReplacementNamed(AppRoutes.onboarding)`.
2. **Onboarding:** three swipeable pages; **Next** advances, **Previous page** goes back,
   **Skip** is available on pages 1–2, and **Get Started** appears on the last page. Both
   **Skip** and **Get Started** call `_finishOnboarding()`:
   - authenticated session → `pushReplacementNamed(AppRoutes.home)`;
   - no session → `pushReplacementNamed(AppRoutes.login)`.
3. **Login (`/login`):** validates email format and non-empty password, calls
   `AuthController.login` → `AuthService.login`. On success,
   `pushNamedAndRemoveUntil(AppRoutes.home, false)` clears the stack. The **Create an
   account** link pushes `/register`.
4. **Register (`/register`):** validates name, email, password rules and confirmation;
   creates the hashed local account and session, then replaces the stack with `/home`.
5. **Main shell:** `MainShell` hosts five tabs in an `IndexedStack` (preserving tab state):

   | Index | Tab | Screen |
   |---|---|---|
   | 0 | Home | `HomeScreen` |
   | 1 | Glossary | `GlossaryScreen` |
   | 2 | Learn | `LearnScreen` |
   | 3 | Saved | `SavedScreen` |
   | 4 | Progress | `ProgressScreen` |

   - Widths **<1024 px** use a bottom navigation bar; widths **≥1024 px** use a side rail.
   - `PopScope` intercepts Android back on non-Home tabs and returns to Home.
   - Home can switch tabs (`onSelectTab`) and open a specific Learn section
     (`onOpenLearn(0..3)` with a revision key so the section updates even when Learn is
     already mounted).
6. **Named feature routes** (built by `AppRouter.onGenerateRoute` with a 380 ms forward /
   280 ms reverse fade+slide transition; fade-only for splash, onboarding, home and term
   detail; string IDs passed as arguments):

   | Route | Constant | Argument | Destination |
   |---|---|---|---|
   | `/` | `AppRoutes.splash` | — | `SplashScreen` |
   | `/onboarding` | `AppRoutes.onboarding` | — | `OnboardingScreen` |
   | `/login` | `AppRoutes.login` | — | `LoginScreen` |
   | `/register` | `AppRoutes.register` | — | `RegisterScreen` |
   | `/home` | `AppRoutes.home` | — | `MainShell` |
   | `/category` | `AppRoutes.category` | category ID (default `contracts`) | `CategoryTermsScreen` |
   | `/term` | `AppRoutes.term` | term ID | `TermDetailScreen` (invalid → Term not found) |
   | `/guide` | `AppRoutes.guide` | guide ID | `GuideDetailScreen` (invalid → not-found view) |
   | `/clause` | `AppRoutes.clause` | clause ID | `ClauseDetailScreen` (invalid → not-found view) |
   | `/scenario` | `AppRoutes.scenario` | scenario ID | `ScenarioDetailScreen` (invalid → not-found view) |
   | `/quiz` | `AppRoutes.quiz` | — | `QuizScreen` |

   Unknown route names fall back to the splash screen.

7. **Feature workflows:**
   - **Glossary:** typing shows suggestions while focused; submitting or tapping a
     suggestion records search history; results are ranked and optionally narrowed by
     category. Tapping a term opens `/term`, which records a recent view, toggles bookmark
     and mastery, and opens related terms via `/term`.
   - **Home:** search shortcuts switch to the Glossary tab; popular chips and the
     term-of-the-day card open `/term`; category cards open `/category` or switch to
     Glossary; quick-learn tiles open Learn sections or `/quiz`.
   - **Learn:** guide and clause detail pages mark themselves read once via a post-frame
     callback. Scenarios require an option and **Check My Answer**; only the correct choice
     calls `markScenarioDone(id)`; wrong choices offer **Try Again**.
   - **Quiz:** checking an answer shows instant feedback; **Next Question** advances and
     the final **See My Results** pushes `QuizResultScreen` via `MaterialPageRoute`, which
     records best/last score and attempts. Mid-quiz exit asks for confirmation.
   - **Saved:** lists saved terms/guides/clauses by kind, filters them and opens the
     corresponding detail route; unbookmarking updates storage reactively.
   - **Progress/Profile:** edit sheet calls `AuthController.updateProfile`; theme buttons
     call `setThemeMode`; switches persist notification preferences; **Sign out** confirms,
     clears the session and navigates to `/login` with the stack cleared.

### Data and "database" management

**There is no SQL or NoSQL database.** All persistence uses the `shared_preferences`
key-value store on the device, wrapped by `StorageService` and `AuthService`.

| Key | Type | Owner | Contents / rules |
|---|---|---|---|
| `workterms.auth.users.v1` | JSON string (list) | `AuthService` | Local accounts: `id`, `name`, `email`, `salt`, `passwordHash`, `iterations`, `createdAt`; malformed JSON falls back to empty list. |
| `workterms.auth.session.v1` | String | `AuthService` | Signed-in user ID; removed on logout. |
| `workterms.theme_mode` | String | `LearningController` | `system` (default), `light` or `dark`. |
| `workterms.bookmarks` | String list | `LearningController` | Bare term ID, `guide:<id>` or `clause:<id>`. |
| `workterms.mastered` | String list | `LearningController` | Mastered glossary term IDs. |
| `workterms.guides_read` | String list | `LearningController` | Read guide IDs. |
| `workterms.clauses_read` | String list | `LearningController` | Read clause IDs. |
| `workterms.scenarios_done` | String list | `LearningController` | Completed scenario IDs. |
| `workterms.recently_viewed` | String list | `LearningController` | Unique term IDs, newest first, max 12. |
| `workterms.search_history` | String list | `LearningController` | Queries ≥2 chars, case-insensitively unique, newest first, max 8. |
| `workterms.pref.daily_reminder` | Bool | `LearningController` | Default `true`. |
| `workterms.pref.practice_reminder` | Bool | `LearningController` | Default `true`. |
| `workterms.pref.progress_summary` | Bool | `LearningController` | Default `false`. |
| `workterms.quiz_best` | Int | `LearningController` | Best quiz percentage, default 0. |
| `workterms.quiz_last` | Int | `LearningController` | Most recent quiz percentage, default 0. |
| `workterms.quiz_attempts` | Int | `LearningController` | Completed quiz attempts, default 0. |

**Data rules:**

1. **Static content** is compiled into the app as Dart data — no seeding, network call or
   migration required.
2. **Controllers load once** in their constructors from `SharedPreferences`; missing keys
   use safe defaults and list getters return unmodifiable views.
3. **Write-through updates:** each mutation updates memory, awaits the storage write and
   calls `notifyListeners()`, so watching widgets rebuild reactively.
4. **Accounts vs learning progress:** accounts are per-user records, but bookmarks,
   mastery, history, quiz scores and preferences are device-wide. Signing out clears only
   the session; learning data remains and is shared by any local account signing in next.
5. **Password security:** a `Random.secure()` 16-byte salt (base64url) is combined with
   12,000 iterations of password-keyed HMAC-SHA256 and XOR accumulation; login recomputes
   the hash and compares it in constant time. Emails are trimmed/lowercased; names collapse
   repeated whitespace. Plaintext passwords are never stored or logged.
6. **No server sync:** uninstalling or clearing app data removes all local accounts,
   bookmarks, progress and settings.

---

## Installation

### Option A — Install the release APK on an Android phone

1. Locate the release APK:
   `apk/workterms-1.0.0.apk` (or `Source-Code/build/app/outputs/flutter-apk/app-release.apk`).
2. Transfer it to the phone via USB, cloud drive or messaging app.
3. On the phone, tap the APK and allow **Install unknown apps** for the source if prompted.
4. Tap **Install**, then **Open** to launch WORKTERMS.
5. Alternatively, with USB debugging enabled and `adb` available:

   ```powershell
   adb install -r apk\workterms-1.0.0.apk
   ```

### Option B — Run from source

**Prerequisites**

- Flutter 3.47.8 stable (Dart 3.13.7)
- JDK 17
- Android SDK with platform/build-tools 36 (for Android builds)
- Android device/emulator with USB debugging, or Chrome for web preview

**Steps**

```powershell
cd Source-Code
flutter pub get
flutter analyze lib test
flutter test
flutter run            # Android device or emulator
# or
flutter run -d chrome --web-port=8080
```

**Build release APK**

```powershell
cd Source-Code
flutter build apk --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\workterms-1.0.0.apk
```

> If `adb` is not on `PATH`, use the full path to `adb.exe` inside the Android SDK
> `platform-tools` folder.

### Option C — Run locally in the browser with APK download

1. Make sure the signed APK is available inside the web build folder:

   ```powershell
   cd Source-Code
   New-Item -ItemType Directory -Force web\downloads | Out-Null
   Copy-Item ..\apk\workterms-1.0.0.apk web\downloads\WORKTERMS-v1.0.0-release.apk -Force
   ```

2. Build the web app (copies `web/downloads/` into `build/web/`):

   ```powershell
   flutter build web --release
   ```

3. Start the local server (Node.js required; default port **8081**, or pass another port):

   ```powershell
   node tools\serve_web.js
   # or: node tools\serve_web.js 9090
   ```

4. Open **http://localhost:8081** in a browser. Tap **Download Android APK** on the
   onboarding/login/register/home/profile screens, or download directly from
   **http://localhost:8081/downloads/WORKTERMS-v1.0.0-release.apk**.

> Port 8080 may already be used by another local server; `tools/serve_web.js` defaults to
> 8081 to avoid that conflict. The server binds to `0.0.0.0` so the same URL works from a
> phone on the same network at `http://<your-computer-IP>:8081`.

---

## Project Structure

```text
worktermsapk/
├── README.md                     Project documentation (this file)
├── CHANGELOG.md                  Commit progression history
├── opencode.json                 Agent/skill wiring for commit workflow
├── apk/
│   ├── README.md                 APK folder instructions
│   └── workterms-1.0.0.apk       Release APK artifact
├── assets/                       Screenshots and marketing assets
├── setup/                        Agent/commit workflow scaffolding
└── Source-Code/                  Flutter application
    ├── pubspec.yaml              Dependencies, fonts, assets, version, launcher icon config
    ├── pubspec.lock              Resolved dependency versions
    ├── analysis_options.yaml     Lint configuration
    ├── README.md                 Source-focused quick reference
    ├── assets/
    │   ├── branding/             App icon source image
    │   └── fonts/                Poppins TTF files (400–800)
    ├── android/                  Android Gradle project
    │   ├── app/build.gradle.kts  namespace/applicationId, signing config, SDK config
    │   ├── app/src/main/         AndroidManifest, Kotlin MainActivity, resources/icons
    │   ├── settings.gradle.kts   Flutter/AGP/Kotlin plugin versions
    │   └── gradle/               Gradle wrapper (9.3.1)
    ├── web/                      Flutter web shell, manifest and downloads/
    │   └── downloads/            WORKTERMS-v1.0.0-release.apk (served to the web download button)
    ├── tools/
    │   └── serve_web.js          Zero-dependency local server for build/web + APK download
    ├── test/
    │   ├── data_test.dart        Glossary/content integrity & search tests
    │   ├── storage_auth_test.dart Auth and local persistence tests
    │   └── widget_test.dart      Splash/onboarding/login/shell widget tests
    └── lib/
        ├── main.dart             Entry point & service wiring
        ├── app.dart              MaterialApp, providers, theme mode, router
        ├── core/
        │   ├── routing/          AppRoutes constants + AppRouter transitions
        │   ├── theme/            AppColors/AppPalette + light/dark themes
        │   ├── utils/            Form validators + web-only APK download bridge
        │   └── widgets/          Buttons, logo, bookmark button, APK download card, reveal, section header
        ├── data/
        │   ├── models/           GlossaryTerm, GuideTopic, AgreementClause, WorkScenario, QuizQuestion, UserAccount
        │   ├── terms/            Five glossary term files (113 terms total)
        │   ├── category_data.dart, glossary_data.dart
        │   ├── guide_data.dart, clause_data.dart, scenario_data.dart, quiz_data.dart
        ├── services/
        │   ├── auth_service.dart    Local account hashing, session, profile
        │   └── storage_service.dart SharedPreferences key wrapper
        ├── state/
        │   ├── auth_controller.dart
        │   └── learning_controller.dart
        └── screens/
            ├── splash/           Animated launch screen
            ├── onboarding/       3-page onboarding + custom illustrations
            ├── auth/             Login, register and shared auth widgets
            ├── home/             MainShell (tabs) + Home dashboard
            ├── glossary/         Glossary search/filter, category, term detail, term card
            ├── learn/            Learn hub, guide detail, clause detail, scenario detail
            ├── quiz/             20-question quiz + result screen
            ├── saved/            Saved bookmarks with filters
            └── progress/         Progress dashboard, profile, achievements, settings
```

---

## Testing & Verification

Executed from `Source-Code/`:

| Command | Result |
|---|---|
| `flutter analyze lib test` | **No issues found** |
| `flutter test` | **23 tests passed** |
| `flutter build apk --release` | **Built successfully** — 54,453,434 bytes (~51.9 MB) |
| `flutter build web --release` | **Built successfully** — `build/web` includes the downloadable APK |
| `node tools/serve_web.js 8081` | Served at `http://localhost:8081`; `/downloads/WORKTERMS-v1.0.0-release.apk` returns HTTP 200 with the same SHA-256 |
| `aapt dump badging app-release.apk` | Package `com.workterms.workterms`, label `WORKTERMS`, minSdk 24, targetSdk 36 |
| `apksigner verify --print-certs app-release.apk` | APK Signature Scheme v2 verified with release certificate |

**Automated test coverage**

- **`data_test.dart`:** at least 100 unique glossary terms (113 present), complete term
  fields, valid categories, every related-term reference resolves, core terms present,
  ranked search/no-results/limit behavior, suggestions, deterministic term of the day,
  category helpers, guide/clause/scenario completeness and links, 20 valid quiz questions
  with explanations.
- **`storage_auth_test.dart`:** registration normalization and no plaintext password on
  disk, correct/incorrect login, case-insensitive duplicate email rejection, unique salts
  and hashes, profile update and email-clash blocking; bookmark persistence by kind,
  mastery/reading/scenario persistence, recently viewed uniqueness/order/cap, search
  history trimming/dedup/limit/removal, theme/notification/quiz-score persistence.
- **`widget_test.dart`:** splash tagline → onboarding transition, onboarding skip → login
  with empty-form validation messages, signed-in onboarding skip → main shell tabs.

---

## Release APK & Signing

- **Flutter build output:** `Source-Code/build/app/outputs/flutter-apk/app-release.apk`
- **Copied release artifact:** `apk/workterms-1.0.0.apk`
- **APK SHA-256:** `8B20AA9B27516B00DE744E631A720BB565F6235C5BAFC23E80240695C9B84724`
- **Signing:** Gradle reads `android/key.properties` (`storePassword`, `keyPassword`,
  `keyAlias`, `storeFile`) and signs with `android/app/workterms-release.jks`. If
  `key.properties` is absent, release builds fall back to debug signing so builds still
  complete.
- **Do not commit** `android/key.properties`, `*.jks`, `*.keystore` or
  `android/local.properties` — they are git-ignored. Keep the keystore and its passwords
  backed up securely; losing them prevents publishing updates to the same app listing.
- **Versioning:** update `version: 1.0.0+1` in `pubspec.yaml` (`versionName+versionCode`)
  before each store release.

---

## Permissions & Privacy

- **No dangerous/runtime permissions** are requested: no camera, location, contacts,
  storage, microphone or notification permission.
- The release manifest contains only the AndroidX-generated internal
  `com.workterms.workterms.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`.
- `android.permission.INTERNET` appears only in the **debug** and **profile** manifests for
  Flutter development tooling; it is not merged into the release manifest.
- All account data, bookmarks, progress and settings remain on the device. No analytics,
  tracking or external transmission is implemented.

---

## Scope Clarification

WORKTERMS is an **employment-terms and workplace-rights learning app**. It does **not**
implement a government-scheme portal: there is no government scheme search, scheme
eligibility engine, scheme database or saved-scheme feature in this codebase. The saved
items are glossary terms, rights/responsibilities guides and agreement clauses only.
