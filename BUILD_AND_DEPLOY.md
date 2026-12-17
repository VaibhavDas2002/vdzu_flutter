# VDZU — Build, Firebase, Google Calendar & Android APK Guide

This guide covers end-to-end setup for Firebase, Google OAuth + Calendar API, Firestore Security Rules, Android release signing, and production APK exports (`com.vdzu.app`).

---

## 1. Prerequisites

- **Flutter SDK:** `3.50.3`+ (`Dart 3.14.3`+) installed and on `PATH` (if installed at `C:\src\flutter`, add `C:\src\flutter\bin` to your User `PATH`)
- **Java JDK:** 17 or 21
- **Android SDK:** Android Platform API 37 + Build-Tools (via Android Studio or `sdkmanager`)
- **Firebase CLI / FlutterFire CLI** (for deploying Firestore rules & optional config):
  ```bash
  npm install -g firebase-tools
  dart pub global activate flutterfire_cli
  ```

---

## 2. Firebase Project Setup (`google-services.json` & OAuth SHA Fingerprints)

1. Open [Firebase Console](https://console.firebase.google.com/) and create or select your project.
2. **Add an Android App:**
   - Package name / Application ID: `com.vdzu.app`
   - App nickname: `VDZU Android`
3. **Register SHA-1 and SHA-256 fingerprints** (required for Google Sign-In & Firebase Auth):
   - **Debug keystore fingerprint** (Windows PowerShell):
     ```powershell
     keytool -list -v -keystore "$env:USERPROFILE\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
     ```
   - **Release keystore fingerprint** (after generating your release `.jks` in Section 5):
     ```powershell
     keytool -list -v -keystore android/app/vdzu-release-key.jks -alias vdzu-release
     ```
   - Copy both **SHA-1** and **SHA-256** values into **Firebase Console -> Project Settings -> Your Android App -> Add fingerprint**.
4. **Enable Authentication & Firestore:**
   - **Authentication -> Sign-in method -> Google -> Enable** (set a project support email).
   - **Cloud Firestore -> Create database** (choose production mode).
5. **Download `google-services.json`:**
   - Place it at `android/app/google-services.json` (gitignored).
   - `android/app/build.gradle.kts` automatically applies `com.google.gms.google-services` when `android/app/google-services.json` is present.
6. **Optional `--dart-define` Firebase configuration:**
   - Copy `dart_defines.json.example` to `dart_defines.json` (gitignored) and populate values from `google-services.json`, **or** rely on `google-services.json` auto-initialization on Android.

---

## 3. Enable Google Calendar API in Google Cloud Console

1. Open [Google Cloud Console](https://console.cloud.google.com/) and select the **same GCP project linked to your Firebase project**.
2. Go to **APIs & Services -> Library**, search for **Google Calendar API**, and click **Enable**.
3. Go to **APIs & Services -> OAuth consent screen**:
   - Configure App Name (`VDZU`), User Support Email, and Developer Contact.
   - Add scopes:
     - `https://www.googleapis.com/auth/calendar.events` (read/write events)
     - `https://www.googleapis.com/auth/calendar.app.created` (create & manage the dedicated `VDZU Events` calendar)
   - While in **Testing** publishing status, add your Google account(s) under **Test users** so OAuth consent succeeds during development.

---

## 4. Deploy Firestore Security Rules

Deploy `firestore.rules` (which enforces strict `users/{uid}/...` isolation and field validation):

```bash
firebase login
firebase init firestore   # Select existing project and point to firestore.rules / firestore.indexes.json
firebase deploy --only firestore:rules
```

---

## 5. Android Release Keystore & Signing Setup

1. **Generate a release keystore** (keep the `.jks` file and passwords private; never commit them):
   ```powershell
   keytool -genkey -v -keystore android/app/vdzu-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias vdzu-release
   ```
2. **Create `android/key.properties`** from `android/key.properties.example`:
   ```powershell
   Copy-Item android/key.properties.example android/key.properties
   ```
   Edit `android/key.properties` with your real keystore passwords, alias (`vdzu-release`), and path (`app/vdzu-release-key.jks`).
   > Both `android/key.properties` and `*.jks` are ignored in `.gitignore`.
3. **Verify Release Configuration:**
   - `android/app/build.gradle.kts` sets:
     - `applicationId = "com.vdzu.app"`
     - `isMinifyEnabled = true` and `isShrinkResources = true` (R8 enabled)
     - `proguard-rules.pro` for Firebase, Google Sign-In, and `flutter_local_notifications`
     - `res/raw/keep.xml` preserving `@mipmap/ic_launcher` and `@drawable/*` icons during resource shrinking.

---

## 6. Verification & Production APK Export Commands

Run codegen, static analysis, and unit tests before building:

```bash
dart run build_runner build
flutter analyze
flutter test
```

### Export Universal Release APK
Produces a single APK supporting all Android ABIs at `build/app/outputs/flutter-apk/app-release.apk`:

```bash
flutter build apk --release
```

*(If using `dart_defines.json` instead of relying purely on `google-services.json`, append `--dart-define-from-file=dart_defines.json`.)*

### Export Optimized Split APKs (Recommended for Distribution)
Produces smaller architecture-specific APKs (`armeabi-v7a`, `arm64-v8a`, `x86_64`) under `build/app/outputs/flutter-apk/`:

```bash
flutter build apk --split-per-abi --release
```

### Optional App Bundle (Google Play Store)
```bash
flutter build appbundle --release
```
