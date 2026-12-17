# Architektura
Feature-first Clean Architecture, zależności presentation → domain ← data; domain bez Flutter, SQL i HTTP. Riverpod composition root w app. Repozytoria abstrakcyjne, implementacje lokalne i zdalne; use case dla złożonych operacji, nie dla każdego gettera.
```
app/lib/
  app/ (router, theme, bootstrap, providers)
  core/ (errors, clock, nutrition math, localization, network)
  features/
    onboarding/ dashboard/ meal/ diary/ statistics/
    weight/ hydration/ settings/ demo/
      domain/ data/ presentation/  # tam, gdzie potrzebne
  l10n/
app/test/ app/integration_test/
assets/foods/ (wersjonowany katalog, licencje)
```
Trasy: /onboarding, /home, /add, /capture, /review, /diary, /meal/:id, /stats, /settings, /weight, /water. Bottom navigation: home, diary, stats, settings; centralna akcja dodawania. Szkic posiłku w providerze, zapis atomowy. UI stany idle/loading/data/empty/error; typowane błędy offline, quota, timeout, invalidInput, noFood, unavailable, unknown. Nie ujawniaj surowych błędów dostawcy. Repozytoria lokalne są źródłem prawdy; nie synchronizuj danych żywieniowych do chmury. Demo używa osobnego źródła fixture, zapis oznaczony source=demo. Zegar wstrzykiwany do testów; data lokalna posiłku utrwalana przy zapisie. Brak własnego backendu i kont użytkowników. Firebase inicjalizuj opcjonalnie, bez blokowania startu offline; adapter MealAnalyzer korzysta z Firebase AI Logic i App Check, konfigurację pobiera z Remote Config z lokalnymi wartościami domyślnymi. Oddziel adapter demo od live. Diagram: Flutter → Drift (lokalnie); Flutter → Firebase AI Logic → Gemini Developer API. Remote Config steruje modelem i wyłącznikiem AI; Crashlytics opcjonalny, bez danych żywieniowych. Katalog USDA dołączony do aplikacji; brak zdalnego wyszukiwania.
