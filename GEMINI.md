# VDZU — Project Rules & Architecture

## Tech Stack

- **Framework:** Flutter (latest stable, e.g., 3.50+ / Dart 3.14+)
- **UI:** Material Design 3 (`useMaterial3: true`), dynamic light/dark theme, responsive layouts
- **State Management:** Riverpod (`flutter_riverpod` + `riverpod_annotation`)
- **Navigation:** `go_router` with declarative, type-safe routes
- **Backend:** Firebase (`firebase_core`, `firebase_auth`, `cloud_firestore`) with offline persistence enabled
- **Google Integration:** `google_sign_in`, `googleapis` (Calendar API v3), `extension_google_sign_in_as_googleapis_auth`
- **Notifications:** `flutter_local_notifications` + `timezone`

## Architecture (Feature-First & Extensible)

- Strictly follow Feature-First Clean Architecture:
  `lib/core/` (theme, router, constants, services, shared widgets, module registry)
  `lib/features/<feature_name>/` (`data/`, `domain/`, `presentation/`)
- Every feature must register itself via a central `FeatureModule` registry in `lib/core/registry/feature_registry.dart` so future modules can be added without modifying core shell/navigation logic.

## Engineering Standards

- Null-safe, strongly typed Dart models using `freezed` and `json_serializable`.
- Never hardcode API keys, OAuth client secrets, or keystore passwords in source files. Use environment configs or `firebase_options.dart` / `key.properties` (gitignored).
- Every Firestore query must be scoped to `users/{uid}/...` with strict Firestore Security Rules.
- Handle loading, empty, and error states cleanly on every screen.

## Verification Loop

- After completing any feature or refactor, always run:
  1. `flutter analyze` (must pass with 0 errors)
  2. `flutter test` (unit tests for repositories and prediction logic must pass)
