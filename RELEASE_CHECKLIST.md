# Release Checklist — NutriVision AI

Aligned with `docs/DEPLOYMENT.md`, `docs/SECURITY.md`, `docs/TESTING.md`, and `docs/ROADMAP.md`.

## 1. Pre-Release Technical Verification
- [x] `dart format --output=none --set-exit-if-changed lib test` passes cleanly
- [x] `flutter analyze` reports `No issues found!`
- [x] `flutter test -j 1` passes all unit, CRUD, migration (`v1 → v3`, `v2 → v3`), accessibility (`200%` text scaling, WCAG contrast >= 4.5:1), security hygiene, telemetry sanitizer, and local benchmark tests
- [x] `flutter build apk --debug` succeeds cleanly without Firebase config
- [x] Unique `applicationId` configured (`io.github.lukiczubakaarrr.nutrivision`, overridable via `-PNUTRIVISION_APPLICATION_ID=...`)
- [x] Android `build.gradle.kts` loads `android/key.properties` when present and never signs `release` with `debug` keys
- [x] `android:allowBackup="false"` verified in `AndroidManifest.xml`
- [x] `.gitignore` excludes `.env`, `key.properties`, `*.jks`, `*.keystore`, `*.p12`, `*.p8`, `*debug_token*`, `*firebase_debug*`, `*.log`

## 2. Author Actions Required Before Public GitHub Release / Play Store
- [ ] **Generate Release Keystore Outside Git**:
  ```bash
  keytool -genkey -v -keystore ~/nutrivision-keys/nutrivision-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias nutrivision-release
  ```
  Copy `app/android/key.properties.example` to `app/android/key.properties` and store an encrypted backup of the keystore off-repo.
- [ ] **Build Signed Release Artifacts**:
  ```bash
  cd app
  flutter build apk --release
  flutter build appbundle --release
  ```
  Compute SHA-256 checksum for GitHub Release:
  - PowerShell: `Get-FileHash app/build/app/outputs/flutter-apk/app-release.apk -Algorithm SHA256`
  - Linux/macOS: `sha256sum app/build/app/outputs/flutter-apk/app-release.apk`
- [ ] **Physical Android Verification**: test both debug APK and signed release APK (`app-release.apk`) offline on a physical Android device across F01–F16 (plus App Check Play Integrity verification if Firebase is connected).
- [ ] **Optional Firebase Live AI Decision**: if enabling F05 live, configure Firebase Spark (`flutterfire configure`), verify EEA/Poland Gemini billing/regional terms, enable Play Integrity / App Attest SHA-256 fingerprints, and run the 20+ weighed-meal benchmark (`app/benchmark/README.md`). If keeping offline/demo-only, leave `ai_enabled = false`.
- [ ] **iOS Build (macOS/Xcode required)**: run `flutter build ipa` / Xcode physical test before claiming iOS support.
- [ ] **Emergency AI Kill Switch**: set Firebase Remote Config `ai_enabled = false` and publish immediately; if abuse continues, disable Generative Language / AI Logic API access in the Firebase / Google Cloud console.

