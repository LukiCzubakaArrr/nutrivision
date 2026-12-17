# Changelog — NutriVision AI

## [1.0.0+1] — 2026-12-10

### Added (MVP Features F01–F16 & Hardening)
- **F01 Onboarding & F14/F15 Localization/Themes:** Guided onboarding (max 3 steps, skip option), Material 3 light/dark/system themes (seed `#247A55`), instant PL/EN language switching (`flutter gen-l10n`), manual daily kcal/macro/water goals without medical recommendations.
- **F02 Dashboard & F09/F10 Offline Diary:** Daily calorie ring, macro progress bars, meal categories (`breakfast`, `lunch`, `dinner`, `snack`), multi-ingredient transactional meals stored in Drift SQLite (schema v3 with migrations `v1 → v2 → v3`), day selector safe across DST transitions, bundled 29-item USDA SR Legacy catalog (`assets/foods/usda_core_v1.json`) with snapshot 100 g values per item.
- **F03 Camera, F04 Gallery & F16 Demo Mode:** In-context camera permission rationale with gallery/manual fallback, gallery picker with cancellation & invalid-file handling, EXIF stripping via JPEG/PNG re-encoding, and 3 offline sample Demo meals with full ingredient editing and saving.
- **F05–F08 AI Adapter & Estimation Review (Feature-flagged):** Optional non-blocking `FirebaseBootstrap` (`firebase_core`, `firebase_ai` GoogleAI provider, `firebase_app_check`, `firebase_remote_config`) defaulting to `ai_enabled = false`, JSON v1 schema validation (`AiMealContractParser`), USDA matching (`UsdaCatalogMatcher`), single-flight guard, local daily limit (`5/day`), explicit photo upload consent, and `/review` resolution for missing portion weights (`null` grams) or unmatched ingredients.
- **F11 Statistics, F12 Weight, F13 Hydration & Reset:** `7 days` / `30 days` charts (`fl_chart`) computing averages strictly across days with entries (distinguishing missing days from `0`), weight CRUD & line trend, hydration quick add (`+150 / +250 / +500 ml`), undo snackbar, inline Dashboard `+250 ml`, and transactional full local data reset + temp file cleanup in Settings.
- **Accessibility, Privacy, Benchmark & CI (Stage 7):** Opt-in Crashlytics (`firebase_crashlytics`) disabled by default with `LogSanitizer`, WCAG AA contrast verification, 200% text scaling fixes on calorie ring and macro rows, offline SQLite/aggregator performance benchmark, AI benchmark evaluator (`AiBenchmarkEvaluator`), and GitHub Actions CI (`.github/workflows/ci.yml`).
- **Release Readiness & Docs (Stage 8):** Android `key.properties` release signing configuration (without debug fallback on release), `PRIVACY_POLICY.md`, `CHANGELOG.md`, `RELEASE_CHECKLIST.md`, and updated portfolio `README.md`.

### Known Limitations
- **F05 Live AI Status:** Implemented and mock-tested, **disabled by default (`ai_enabled = false`)** because Firebase config (`google-services.json` / `firebase_options.dart`) is absent and Gemini Developer API Free Tier does not permit public client distribution in EEA/Poland without billing.
- **20-Meal Live AI Benchmark:** Evaluator (`AiBenchmarkEvaluator`) is tested; live 20+ weighed-meal measurements have not been run without live Firebase/Gemini access.
- **iOS:** Code uses cross-platform Flutter plugins with `Info.plist` permission keys, but iOS compilation, signing, and physical testing require macOS/Xcode and have not been executed on Windows.
- **Release Signing Keystore:** Release keystore (`android/key.properties`, `*.jks`) is not included in the repository by design (`docs/SECURITY.md`).

