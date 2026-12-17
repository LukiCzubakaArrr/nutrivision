# NutriVision AI

**Local-first Flutter nutrition diary with meal photo review, USDA catalog matching, hydration/weight tracking, and privacy-first optional Firebase AI Logic.**

> **Disclaimer / Zastrzeżenie:** NutriVision AI provides informational nutritional estimates derived from the bundled USDA FoodData Central subset and user entries. It is **not** a medical tool and does not diagnose, treat, or provide clinical dietary advice.  
> **Live AI Notice:** Feature **F05 (live Gemini AI photo analysis)** is implemented, validated with schema/mock tests, and **disabled by default (`ai_enabled = false`)** because Firebase config files are intentionally absent from Git and Gemini Developer API Free Tier does not permit public client distribution in EEA/Poland without billing. Offline features and the 3-preset **Demo Mode** work out of the box with zero accounts and zero network costs.

---

## Key Features (MVP F01–F16)

| ID | Feature | Status | Notes |
|---|---|---|---|
| F01 | Onboarding | Implemented & tested | PL/EN selection, optional manual kcal/macro/water goals, skip option |
| F02 | Dashboard | Implemented & tested | Calorie ring, macro progress bars, water quick-add (`+250 ml`), day selector |
| F03 | Camera capture | Implemented & tested | In-context permission rationale, EXIF stripping, gallery/manual fallback |
| F04 | Gallery picker | Implemented & tested | System picker, JPEG/PNG validation (`<= 2 MB`), EXIF removal |
| F05 | Live AI photo analysis | Implemented & mock-tested (`ai_enabled = false` live) | Firebase AI Logic (Gemini Developer API) + App Check + Remote Config + consent |
| F06 | Portion weight estimation | Implemented & tested | Explicit null-gram warning & review prompt before save |
| F07 | Ingredient editor | Implemented & tested | Add/edit/remove items, live calorie/macro recalculation |
| F08 | Grounded kcal/macros | Implemented & tested | `grams / 100 * per100g`; no ungrounded LLM calorie guessing |
| F09 | Offline manual meal | Implemented & tested | Search 29-item bundled USDA SR Legacy catalog (PL/EN) or enter custom 100 g |
| F10 | Diary & history | Implemented & tested | Breakfast/lunch/dinner/snack categories, atomic SQLite persistence, edit/delete |
| F11 | 7/30-day statistics | Implemented & tested | `fl_chart` calories, hydration & weight charts; averages over days with entries only |
| F12 | Body weight log | Implemented & tested | `kg` CRUD + date picker + trend line (omits missing days, never plots `0`) |
| F13 | Hydration log | Implemented & tested | Quick `+150 / +250 / +500 ml`, custom ml, Undo snackbar, daily goal progress |
| F14 | Themes | Implemented & tested | Material 3 (seed `#247A55`): System / Light / Dark persisted in Drift |
| F15 | Localization (PL/EN) | Implemented & tested | Live ARB switch (`flutter gen-l10n`), locale-aware number/date formatting |
| F16 | Offline Demo Mode | Implemented & tested | 3 pre-bundled offline demo meals with edit & save flow |

---

## Architecture & Tech Stack
- **Architecture:** Feature-first Clean Architecture (`presentation → domain ← data`) under `app/lib/`
- **State & Navigation:** `flutter_riverpod` (`^3.5.0`) + `go_router` (`^18.2.0`)
- **UI & Charts:** Material Design 3 (`material_ui`, WCAG AA contrast verified, 200% text scaling tested) + `fl_chart` (`^1.3.2`)
- **Local Persistence:** `drift` + SQLite (`^2.36.0`), schema version **3** with migrations `v1 → v2 → v3`, `PRAGMA foreign_keys = ON`, `android:allowBackup="false"`, bundled `app/assets/foods/usda_core_v1.json`
- **Optional Firebase (Spark / Zero-Cost):** `firebase_core`, `firebase_ai` (`FirebaseAI.googleAI()`), `firebase_app_check`, `firebase_remote_config`, opt-in `firebase_crashlytics` (`LogSanitizer` PII redaction, disabled by default)
- **CI:** `.github/workflows/ci.yml` (`dart format --output=none --set-exit-if-changed`, `flutter analyze`, `flutter test -j 1`, `flutter build apk --debug`)

---

## Local Development & Verification

```bash
cd app
flutter pub get
flutter gen-l10n
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test -j 1 --reporter expanded
flutter build apk --debug
```

Verified locally on Flutter `3.50.2` / Dart `3.14.2` (Windows):
- `flutter gen-l10n`: exit code `0`
- `dart format --output=none --set-exit-if-changed lib test`: `85 files (0 changed)`
- `flutter analyze`: `No issues found!`
- `flutter test -j 1`: all automated unit, Drift CRUD/migration (`v1 → v3`, `v2 → v3`), widget flow, 200% accessibility/contrast, telemetry sanitization, security hygiene, and offline 30-day performance benchmark tests passed (`< 1000 ms` local query target)
- `flutter build apk --debug`: succeeds cleanly offline without Firebase configuration

---

## Release Signing, Privacy & Known Limitations
- **Release Signing:** See [RELEASE_CHECKLIST.md](RELEASE_CHECKLIST.md) and [app/android/key.properties.example](app/android/key.properties.example). Never sign release builds with debug keys or commit `key.properties` / `*.jks`. Default `applicationId` is `io.github.lukiczubakaarrr.nutrivision` (overridable via `-PNUTRIVISION_APPLICATION_ID=...`).
- **Privacy & Play Data Safety:** See [PRIVACY_POLICY.md](PRIVACY_POLICY.md).
- **Known Limitations:**
  1. Live F05 Gemini analysis and the 20+ weighed-meal live AI benchmark (`app/benchmark/README.md`) require author-configured Firebase + billing/regional compliance verification and were not executed live.
  2. Physical Android debug/release APK smoke testing was not executed in the headless Windows environment.
  3. iOS build & runtime testing require macOS/Xcode and have not been executed.

---

## Documentation Index
- Rules & Specifications: `AGENTS.md`, `docs/PRD.md`, `docs/ARCHITECTURE.md`, `docs/DATABASE.md`, `docs/AI_INTEGRATION.md`, `docs/SECURITY.md`, `docs/DESIGN_SYSTEM.md`, `docs/TESTING.md`, `docs/ROADMAP.md`, `docs/DEPLOYMENT.md`
- Project Status & Stage Logs: [STATUS.md](STATUS.md)
- Release Notes & Governance: [CHANGELOG.md](CHANGELOG.md), [PRIVACY_POLICY.md](PRIVACY_POLICY.md), [RELEASE_CHECKLIST.md](RELEASE_CHECKLIST.md)
