# VDZU (`vdzu_flutter`)

Personal utility mobile application built with **Flutter**, **Dart**, **Material Design 3**, **Riverpod**, **GoRouter**, **Firebase**, and **Google Calendar API v3**.

## Features

- **Google Sign-In & Calendar OAuth:** Persistent Firebase Auth + `google_sign_in` v7 with `calendar.events` authorization, Settings theme toggle (`System` / `Light` / `Dark`), and Calendar permission management.
- **Wishlist Tracker & Store (`users/{uid}/wishlist`):** Add, edit, categorize, prioritize, filter, sort, launch external product links, and view per-currency estimated cost summaries.
- **Multi-Person Cycle Tracker (`users/{uid}/cycle_profiles/{profileId}/logs`):** Track 1+ profiles with custom avatars/colors, interactive `TableCalendar` highlights, pure Dart `CyclePredictionEngine` (next period, ovulation, fertile window, phase), and local reminder notifications.
- **Birthday & Event Tracker + Google Calendar Sync (`users/{uid}/events`):** Live countdowns, annual recurrence, milestone age calculations, local reminder offsets (`7d`, `1d`, `0d`), and duplicate-free push/pull sync with Google Calendar (`googleCalendarEventId`).
- **Extensible Bento Dashboard:** `FeatureModule` + `FeatureRegistry` architecture allowing new modules to plug into navigation, routing, and the Home Bento grid from a single registration list.

## Local Development

```bash
flutter pub get
dart run build_runner build
flutter analyze
flutter test
```

See [BUILD_AND_DEPLOY.md](BUILD_AND_DEPLOY.md) for Firebase setup, SHA fingerprint registration, Firestore rules deployment, and signed Android APK export commands.

## GitHub Actions CI/CD

Workflows under `.github/workflows/`:

- `ci.yml` — Runs `build_runner`, `flutter analyze`, `flutter test --coverage`, and debug APK build verification on pushes/PRs to `main`.
- `release-apk.yml` — Builds universal and `--split-per-abi` signed release APKs on `v*.*.*` tags or manual trigger (attaches APKs to GitHub Releases on tags).
- `firestore-rules.yml` — Deploys `firestore.rules` when `FIREBASE_SERVICE_ACCOUNT` is configured.

### Optional GitHub Repository Secrets (for Release & Rules Automation)

| Secret | Purpose |
|---|---|
| `GOOGLE_SERVICES_JSON_BASE64` | Base64-encoded `android/app/google-services.json` |
| `ANDROID_KEYSTORE_BASE64` | Base64-encoded `android/app/vdzu-release.jks` |
| `ANDROID_KEY_PROPERTIES` | Contents of `android/key.properties` |
| `DART_DEFINES_JSON` | Optional contents of `dart_defines.json` |
| `FIREBASE_SERVICE_ACCOUNT` | GCP Service Account JSON with Firebase Rules deploy access |
