# Privacy Policy / Polityka prywatności — NutriVision AI

**Effective date / Data wejścia w życie:** 2026-12-10  
**Applies to / Dotyczy:** NutriVision AI (`v1.0.0+1`)

---

## English

### 1. Summary
NutriVision AI is a **local-first, account-free** nutrition diary. Meals, ingredients, hydration logs, body weight entries, and daily goals are stored locally on your device in an SQLite database (`Drift`). There are **no user accounts, no cloud sync, no ads, and no Firebase Analytics**.

### 2. Data Stored Locally on Your Device
- **Nutrition & Tracking Records:** meals, ingredients, calories, macronutrients, water intake (ml), body weight (kg), goals, language (`PL`/`EN`), theme preference, and consent flags.
- **System Backup:** `android:allowBackup="false"` is configured in `AndroidManifest.xml` to prevent automatic Android cloud backup of local health/nutrition data.
- **User Control & Deletion:** You can delete individual entries anytime or erase **all** local data and temporary image files via **Settings → Delete all local data**.

### 3. Camera & Gallery Photos
- Photos captured in the app or selected from the gallery are resized and re-encoded locally so **EXIF metadata (including GPS/camera tags) is stripped** before any preview or analysis.
- Photos are **not** saved permanently or uploaded automatically.
- In offline / Demo Mode, no photos leave your device.

### 4. Optional AI Meal Photo Analysis (Disabled by Default)
- Live AI analysis uses **Firebase AI Logic (Gemini Developer API)** and **Firebase App Check** only when:
  1. Firebase configuration (`google-services.json` / `GoogleService-Info.plist`) is present in the build,
  2. Remote Config `ai_enabled` is enabled (`false` by default in unconfigured/offline builds), and
  3. You explicitly grant photo upload consent (`AI photo upload consent` in preview or Settings).
- Before uploading, the app warns **never to photograph people, faces, IDs, documents, or sensitive locations**.
- Uploaded images are processed by Google Firebase / Gemini Developer API according to the active service terms; NutriVision AI **does not promise zero third-party server retention** on external provider infrastructure. You can revoke AI consent or use **Manual Entry** and **Demo Mode** completely offline at any time.

### 5. Optional Diagnostics (Firebase Crashlytics — Opt-In Only)
- Crash reporting (`firebase_crashlytics`) is **disabled by default** (`crashlyticsConsentGranted = false`) and requires both Firebase configuration and your explicit opt-in in **Settings → Anonymous crash reports (Crashlytics)**.
- All diagnostic summaries pass through `LogSanitizer`, which redacts file paths, API keys, tokens, email addresses, JSON payloads, and base64 image data. No meal data, health metrics, photos, prompts, or user identifiers are attached.

### 6. Medical Disclaimer
NutriVision AI provides informational nutritional estimates derived from the bundled USDA FoodData Central subset and user entries. It is **not** a medical device and **does not diagnose, treat, cure, or prevent any disease**, nor provide clinical dietary prescriptions.

---

## Polski

### 1. Podsumowanie
NutriVision AI jest dziennikiem żywieniowym typu **local-first, bez kont użytkownika**. Posiłki, składniki, nawodnienie, masa ciała i cele dzienne są przechowywane wyłącznie lokalnie na urządzeniu w bazie SQLite (`Drift`). Aplikacja **nie zawiera reklam, kont użytkownika, synchronizacji z chmurą ani Firebase Analytics**.

### 2. Dane przechowywane lokalnie
- **Dane żywieniowe i ustawienia:** posiłki, składniki, kalorie, makroskładniki, nawodnienie (ml), masa ciała (kg), cele, język (`PL`/`EN`), motyw oraz zgody użytkownika.
- **Kopia zapasowa systemu:** plik `AndroidManifest.xml` ustawia `android:allowBackup="false"`, aby ograniczyć automatyczne kopie zapasowe danych w chmurze systemu Android.
- **Usuwanie danych:** pojedyncze wpisy można usuwać w dowolnym momencie, a całość bazy wraz z plikami tymczasowymi można trwale usunąć w **Ustawienia → Usuń wszystkie dane lokalne**.

### 3. Aparat i zdjęcia z galerii
- Zdjęcia z aparatu i galerii są skalowane i przekodowywane lokalnie, co **usuwa metadane EXIF** (w tym lokalizację GPS i model urządzenia) przed podglądem lub analizą.
- Zdjęcia **nie** są domyślnie zapisywane na stałe ani wysyłane w tle.

### 4. Opcjonalna analiza AI zdjęć (domyślnie wyłączona)
- Żywa analiza AI korzysta z **Firebase AI Logic (Gemini Developer API)** i **Firebase App Check** wyłącznie wtedy, gdy:
  1. w kompilacji obecna jest konfiguracja projektu Firebase,
  2. parametr Remote Config `ai_enabled` ma wartość `true` (domyślnie `false`), oraz
  3. użytkownik wyraźnie udzieli zgody przed wysłaniem zdjęcia.
- Przed wysłaniem wyświetlane jest ostrzeżenie, by **nie fotografować osób ani dokumentów**. Aplikacja **nie obiecuje braku retencji po stronie zewnętrznego dostawcy** po wysłaniu zdjęcia. Zgodę można cofnąć w Ustawieniach lub korzystać wyłącznie z trybu ręcznego i Demo offline.

### 5. Opcjonalna diagnostyka awarii (Crashlytics — opt-in)
- Zbieranie raportów awarii jest **domyślnie wyłączone** i uruchamiane dopiero po wyraźnej zgodzie użytkownika w Ustawieniach oraz przy skonfigurowanym Firebase.
- Komunikaty błędów są filtrowane przez `LogSanitizer` (usuwanie ścieżek, kluczy, tokenów, adresów e-mail, JSON i danych obrazów). Raporty nie zawierają zdjęć, promptów, danych zdrowotnych ani identyfikatorów użytkownika.

### 6. Zastrzeżenie medyczne
Wszystkie wyliczenia mają charakter informacyjny i szacunkowy (w oparciu o lokalny katalog USDA FoodData Central oraz wpisy użytkownika). Aplikacja **nie udziela porad medycznych ani dietetycznych** i nie służy do diagnozowania ani leczenia chorób.

---

## Google Play Data Safety Reference (Code-Aligned)
- **Data shared with third parties:** None by default offline. Meal photo (only if user enables live AI & grants explicit upload consent). App diagnostics (only if user opts into Crashlytics on Firebase-configured build).
- **Data collected by app:** User nutrition/weight/water records stored strictly **on-device** only; deleted permanently upon user reset or uninstall.
- **Security practices:** `android:allowBackup="false"`, EXIF removal prior to upload, `LogSanitizer` redaction, Firebase App Check on live builds, no billing/Firestore/Auth backend.

