# NutriVision AI (`app/`)

Flutter application module for **NutriVision AI**. See the root [README.md](../README.md), [PRIVACY_POLICY.md](../PRIVACY_POLICY.md), and [RELEASE_CHECKLIST.md](../RELEASE_CHECKLIST.md) for architecture, privacy guarantees, and release instructions.

## Quick Commands

```bash
flutter pub get
flutter gen-l10n
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test -j 1 --reporter expanded
flutter build apk --debug
```

## Release Signing Setup (Outside Git)
1. Copy `android/key.properties.example` to `android/key.properties` (gitignored).
2. Point `storeFile` to your release `.jks` keystore outside the repository.
3. Build with your unique application ID:
   ```bash
   flutter build apk --release -PNUTRIVISION_APPLICATION_ID=your.unique.application.id
   flutter build appbundle --release -PNUTRIVISION_APPLICATION_ID=your.unique.application.id
   ```
