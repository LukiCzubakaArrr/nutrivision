// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'NutriVision AI';

  @override
  String get demoBadge => 'TRYB DEMO • PRZYKŁAD OFFLINE';

  @override
  String get demoModeTitle => 'Tryb demo';

  @override
  String get demoModeSubtitle =>
      'Przejrzyj przykładową estymację posiłku bez sieci i kluczy API.';

  @override
  String get demoOpenCta => 'Otwórz tryb demo';

  @override
  String get demoExitCta => 'Wyjdź z trybu demo';

  @override
  String get demoEditAndSaveCta => 'Edytuj i zapisz posiłek demo';

  @override
  String get demoSampleSelectorLabel => 'Wybierz przykładowy posiłek';

  @override
  String get demoEstimateDisclaimer =>
      'Wynik jest szacunkiem. Sprawdź składniki i porcje.';

  @override
  String get demoOfflineNotice =>
      'Działa całkowicie offline na danych przykładowych. Zdjęcia ani dane nie są wysyłane.';

  @override
  String get demoNoFakeAnalysisNotice =>
      'Tryb demo nie udaje analizy AI dla dowolnych zdjęć.';

  @override
  String get onboardingTitle => 'Witaj w NutriVision AI';

  @override
  String get onboardingSubtitle =>
      'Lokalny dziennik żywieniowy z analizą zdjęć posiłków. Twoje dane zostają na urządzeniu.';

  @override
  String get onboardingStepInfo =>
      'Krok 1 z 2: Wybierz język lub sprawdź tryb demo.';

  @override
  String get onboardingGoalsTitle => 'Dzienne cele (opcjonalne)';

  @override
  String get onboardingGoalsSubtitle =>
      'Wpisz własne cele lub pomiń. Aplikacja nie układa diet ani nie udziela porad medycznych.';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingBack => 'Wstecz';

  @override
  String get onboardingSaveStart => 'Zapisz i rozpocznij';

  @override
  String get onboardingStartDemo => 'Wypróbuj tryb demo';

  @override
  String get onboardingSkip => 'Przejdź do aplikacji';

  @override
  String get onboardingLanguageLabel => 'Język';

  @override
  String get goalKcalLabel => 'Dzienny cel kalorii (kcal, opcjonalnie)';

  @override
  String get goalProteinLabel => 'Cel białka (g, opcjonalnie)';

  @override
  String get goalFatLabel => 'Cel tłuszczów (g, opcjonalnie)';

  @override
  String get goalCarbsLabel => 'Cel węglowodanów (g, opcjonalnie)';

  @override
  String get goalWaterLabel => 'Cel nawodnienia (ml, opcjonalnie)';

  @override
  String get goalPositiveError => 'Wpisz dodatnią liczbę lub pozostaw puste.';

  @override
  String get navHome => 'Start';

  @override
  String get navDiary => 'Dziennik';

  @override
  String get navStats => 'Statystyki';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get navAddMealTooltip => 'Dodaj posiłek';

  @override
  String get homeTitle => 'Dzisiaj';

  @override
  String homeGoalSummary(String kcal) {
    return 'Dzienny cel kalorii: $kcal kcal';
  }

  @override
  String get homeNoGoalSet => 'Nie ustawiono jeszcze dziennego celu kalorii.';

  @override
  String get homeOpenDemo => 'Zobacz przykładowy posiłek';

  @override
  String get homeGoToAdd => 'Dodaj posiłek';

  @override
  String get dashboardConsumedLabel => 'Zjedzono';

  @override
  String get dashboardRemainingLabel => 'Pozostało';

  @override
  String get dashboardExceededLabel => 'Przekroczono';

  @override
  String dashboardGoalLabel(String kcal) {
    return 'Cel: $kcal kcal';
  }

  @override
  String get dashboardProteinLabel => 'Białko';

  @override
  String get dashboardFatLabel => 'Tłuszcz';

  @override
  String get dashboardCarbsLabel => 'Węglowodany';

  @override
  String dashboardMacroProgress(String value, String goal) {
    return '$value / $goal g';
  }

  @override
  String dashboardMacroValue(String value) {
    return '$value g';
  }

  @override
  String get dashboardMealsHeader => 'Posiłki w wybranym dniu';

  @override
  String get dashboardNoMeals => 'Brak posiłków zapisanych dla tego dnia.';

  @override
  String get dashboardWaterTitle => 'Nawodnienie';

  @override
  String dashboardWaterProgress(String ml, String goal) {
    return '$ml / $goal ml';
  }

  @override
  String dashboardWaterValue(String ml) {
    return '$ml ml';
  }

  @override
  String get dashboardWaterStageNote =>
      'Dotknij, aby zarządzać nawodnieniem lub dodać porcję.';

  @override
  String get waterTitle => 'Nawodnienie';

  @override
  String get waterQuickAddLabel => 'Szybkie dodanie';

  @override
  String waterQuickAmount(int ml) {
    return '+$ml ml';
  }

  @override
  String get waterCustomLabel => 'Własna porcja (ml)';

  @override
  String get waterAddCta => 'Dodaj wodę';

  @override
  String get waterUndoCta => 'Cofnij';

  @override
  String waterAddedMessage(int ml) {
    return 'Dodano $ml ml.';
  }

  @override
  String get waterValidationMl => 'Wpisz ml > 0 i <= 10000.';

  @override
  String get waterHistoryHeader => 'Wpisy w wybranym dniu';

  @override
  String get waterEmpty => 'Brak wpisów nawodnienia dla tego dnia.';

  @override
  String get waterDeleteTooltip => 'Usuń wpis wody';

  @override
  String get weightTitle => 'Masa ciała';

  @override
  String get weightAddTitle => 'Dodaj pomiar';

  @override
  String get weightEditTitle => 'Edytuj pomiar';

  @override
  String get weightKgLabel => 'Masa ciała (kg)';

  @override
  String get weightDateLabel => 'Data';

  @override
  String get weightSaveCta => 'Zapisz pomiar';

  @override
  String get weightValidationKg => 'Wpisz masę > 0 i <= 500 kg.';

  @override
  String weightLatestLabel(String kg) {
    return 'Ostatni pomiar: $kg kg';
  }

  @override
  String get weightTrendChartLabel =>
      'Trend masy ciała z dni z pomiarami (dni bez wpisu pominięte)';

  @override
  String get weightEmpty => 'Brak zapisanych pomiarów masy ciała.';

  @override
  String get weightDeleteConfirmTitle => 'Usunąć pomiar?';

  @override
  String get weightDeleteConfirmBody =>
      'Ten pomiar masy ciała zostanie trwale usunięty.';

  @override
  String get statsTitle => 'Statystyki';

  @override
  String get statsWindow7Days => '7 dni';

  @override
  String get statsWindow30Days => '30 dni';

  @override
  String statsEmpty(int days) {
    return 'Brak posiłków, wody ani pomiarów wagi z ostatnich $days dni.';
  }

  @override
  String get statsAveragesTitle => 'Średnie (wyłącznie z dni z wpisami)';

  @override
  String statsDaysWithMeals(int count, int days) {
    return '$count z $days dni z posiłkami';
  }

  @override
  String statsAvgKcal(String kcal) {
    return 'Śr. kcal: $kcal kcal';
  }

  @override
  String statsAvgMacros(String protein, String fat, String carbs) {
    return 'Śr. makro: B $protein g • T $fat g • W $carbs g';
  }

  @override
  String statsAvgWater(int count, String ml) {
    return 'Śr. woda ($count dni): $ml ml';
  }

  @override
  String get statsNoWaterData => 'Brak wpisów wody w tym oknie.';

  @override
  String get statsNoWeightData => 'Brak pomiarów wagi w tym oknie.';

  @override
  String get statsCaloriesChartTitle =>
      'Dzienne kalorie (brak wpisu odróżniony od zera)';

  @override
  String get statsWaterChartTitle => 'Dzienne nawodnienie (ml)';

  @override
  String get statsWeightChartTitle => 'Trend masy ciała (kg)';

  @override
  String get statsOpenWater => 'Dziennik wody';

  @override
  String get statsOpenWeight => 'Pomiary wagi';

  @override
  String get settingsTrackingSection => 'Śledzenie';

  @override
  String get settingsResetButton => 'Usuń wszystkie lokalne dane';

  @override
  String get settingsResetConfirmTitle => 'Usunąć wszystkie lokalne dane?';

  @override
  String get settingsResetConfirmBody =>
      'Wszystkie posiłki, składniki, wpisy wody, pomiary masy ciała, cele oraz pliki tymczasowe na tym urządzeniu zostaną trwale usunięte.';

  @override
  String get settingsResetConfirmAction => 'Usuń wszystko';

  @override
  String get settingsResetDoneMessage => 'Usunięto wszystkie lokalne dane.';

  @override
  String get settingsStageNote =>
      'Bez kont, bez reklam i bez chmury. Wszystkie dane żywieniowe pozostają lokalnie na tym urządzeniu.';

  @override
  String get dayPreviousTooltip => 'Poprzedni dzień';

  @override
  String get dayNextTooltip => 'Następny dzień';

  @override
  String get dayTodayLabel => 'Dzisiaj';

  @override
  String get addMealTitle => 'Dodaj posiłek';

  @override
  String get addMealSubtitle =>
      'Zrób zdjęcie, wybierz z galerii, wpisz ręcznie offline lub przetestuj 3 przykłady demo.';

  @override
  String get addOptionCameraTitle => 'Zrób zdjęcie posiłku';

  @override
  String get addOptionCameraDesc =>
      'Kontekstowy podgląd aparatu z usunięciem EXIF i lokalną weryfikacją.';

  @override
  String get addOptionGalleryTitle => 'Wybierz z galerii';

  @override
  String get addOptionGalleryDesc =>
      'Importuj istniejące zdjęcie JPEG/PNG przetwarzane lokalnie bez zapisu.';

  @override
  String get addOptionManualTitle => 'Wpis ręczny (Offline)';

  @override
  String get addOptionManualDesc =>
      'Wyszukaj produkt w lokalnym katalogu USDA lub wpisz własne wartości na 100 g.';

  @override
  String get addOptionDemoTitle => 'Przykładowe posiłki demo (3 gotowe)';

  @override
  String get addOptionDemoDesc =>
      'Przejrzyj 3 przykłady offline, edytuj gramaturę i zapisz jako wpis demo.';

  @override
  String get captureTitle => 'Zdjęcie posiłku';

  @override
  String get capturePermissionContextTitle => 'Dostęp do aparatu';

  @override
  String get capturePermissionContextBody =>
      'NutriVision AI używa aparatu wyłącznie do podglądu posiłku. Metadane EXIF są usuwane, a zdjęcie nie jest nigdzie wysyłane bez Twojej zgody.';

  @override
  String get captureGrantCameraCta => 'Uruchom aparat';

  @override
  String get captureShutterCta => 'Zrób zdjęcie';

  @override
  String get capturePermissionDeniedTitle => 'Brak dostępu do aparatu';

  @override
  String get capturePermissionDeniedBody =>
      'Bez uprawnień aparatu nadal możesz wybrać zdjęcie z galerii albo wpisać składniki ręcznie offline.';

  @override
  String get captureUnavailableTitle => 'Aparat niedostępny na tym urządzeniu';

  @override
  String get captureUnavailableBody =>
      'Wybierz zdjęcie z galerii lub przejdź do wpisu ręcznego.';

  @override
  String get captureOpenGalleryCta => 'Wybierz z galerii';

  @override
  String get captureManualFallbackCta => 'Wpisz ręcznie';

  @override
  String get captureCancelledMessage => 'Anulowano wybór zdjęcia.';

  @override
  String get captureInvalidImageError =>
      'Nie można użyć tego pliku. Wybierz poprawny obraz JPEG lub PNG do 2 MB.';

  @override
  String get previewTitle => 'Podgląd zdjęcia';

  @override
  String previewSpecs(int width, int height, String kb) {
    return '$width×$height px • $kb KB • EXIF usunięte';
  }

  @override
  String get previewOfflineAiNotice =>
      'Analiza live AI jest obecnie wyłączona lub nieskonfigurowana. Aplikacja nigdy nie udaje AI dla dowolnych zdjęć — przejdź do wpisu ręcznego albo trybu demo.';

  @override
  String get previewRetakeCta => 'Ponów / zmień';

  @override
  String get previewContinueManualCta => 'Przejdź do wpisu ręcznego';

  @override
  String get aiAnalyzeCta => 'Analizuj przez AI';

  @override
  String get aiAnalyzingProgress => 'Analizuję zdjęcie posiłku…';

  @override
  String aiRemainingAttempts(int remaining, int limit) {
    return 'Pozostałe lokalne próby AI dziś: $remaining / $limit';
  }

  @override
  String get aiConsentTitle => 'Wysłać zdjęcie do analizy AI?';

  @override
  String get aiConsentBody =>
      'Pomniejszone zdjęcie (bez metadanych EXIF) zostanie wysłane do Firebase AI Logic (Gemini Developer API) wyłącznie w celu oszacowania składników i porcji posiłku.\n\nNie fotografuj osób, twarzy, dokumentów ani wrażliwych danych. Zależnie od planu usługi dane mogą być przetwarzane przez Google zgodnie z regulaminem.\n\nZamiast tego możesz anulować i użyć wpisu ręcznego lub trybu demo offline.';

  @override
  String get aiConsentAccept => 'Rozumiem, analizuj';

  @override
  String get aiConsentDecline => 'Anuluj';

  @override
  String get aiErrorOffline =>
      'Brak połączenia z internetem. Spróbuj ponownie online lub wpisz posiłek ręcznie.';

  @override
  String get aiErrorQuota =>
      'Osiągnięto limit analiz AI. Spróbuj później lub wpisz posiłek ręcznie.';

  @override
  String get aiErrorTimeout =>
      'Przekroczono czas analizy (30 s). Sprawdź sieć lub wpisz posiłek ręcznie.';

  @override
  String get aiErrorNoFood =>
      'Nie rozpoznano jedzenia na zdjęciu. Zrób nowe zdjęcie lub wpisz składniki ręcznie.';

  @override
  String get aiErrorInvalidResponse =>
      'Model zwrócił niepoprawną odpowiedź. Spróbuj ponownie lub wpisz ręcznie.';

  @override
  String get aiErrorUnavailable =>
      'Analiza live AI jest obecnie niedostępna. Skorzystaj z trybu demo lub wpisu ręcznego.';

  @override
  String get aiErrorBlocked =>
      'Analiza nie mogła zostać ukończona ze względu na zgodę lub zasady bezpieczeństwa.';

  @override
  String get aiErrorInvalidInput =>
      'Obraz nie przeszedł walidacji lub inna analiza jest już w toku.';

  @override
  String get aiErrorUnknown =>
      'Nieoczekiwany błąd analizy. Użyj wpisu ręcznego.';

  @override
  String get mealCategoryBreakfast => 'Śniadanie';

  @override
  String get mealCategoryLunch => 'Obiad';

  @override
  String get mealCategoryDinner => 'Kolacja';

  @override
  String get mealCategorySnack => 'Przekąska';

  @override
  String get mealSourceManual => 'Ręczny';

  @override
  String get mealSourceAi => 'AI';

  @override
  String get mealSourceDemo => 'Demo';

  @override
  String get mealEditorTitleNew => 'Nowy posiłek';

  @override
  String get mealEditorTitleEdit => 'Edycja posiłku';

  @override
  String get mealTitleLabel => 'Nazwa posiłku';

  @override
  String get mealTitleHint => 'np. Kurczak z ryżem';

  @override
  String get mealCategoryLabel => 'Kategoria';

  @override
  String get mealAddFromUsda => 'Dodaj z katalogu USDA';

  @override
  String get mealAddCustomItem => 'Wpisz własny produkt (100 g)';

  @override
  String get mealSearchUsdaTitle => 'Szukaj w lokalnym katalogu USDA';

  @override
  String get mealSearchHint =>
      'Szukaj po polsku lub angielsku (np. ryż, chicken)';

  @override
  String get mealSearchEmpty =>
      'Brak pasujących produktów w lokalnym katalogu.';

  @override
  String get mealCustomTitle => 'Własny produkt (wartości na 100 g)';

  @override
  String get mealItemNameLabel => 'Nazwa składnika';

  @override
  String get mealGramsLabel => 'Masa porcji (g)';

  @override
  String get mealKcal100gLabel => 'Kalorie (kcal / 100 g)';

  @override
  String get mealProtein100gLabel => 'Białko (g / 100 g)';

  @override
  String get mealFat100gLabel => 'Tłuszcz (g / 100 g)';

  @override
  String get mealCarbs100gLabel => 'Węglowodany (g / 100 g)';

  @override
  String get mealAddItemCta => 'Dodaj składnik';

  @override
  String get mealUpdateItemCta => 'Zapisz składnik';

  @override
  String get mealCancel => 'Anuluj';

  @override
  String get mealSaveCta => 'Zapisz posiłek';

  @override
  String get mealNeedsItemsError =>
      'Dodaj co najmniej jeden składnik przed zapisem.';

  @override
  String get mealDraftIncompleteWarning =>
      'Uzupełnij brakujące gramatury lub dopasowania USDA przed zapisem.';

  @override
  String get mealItemNeedsGrams =>
      'Brak gramatury — kliknij Edytuj, aby wpisać gramy.';

  @override
  String get mealItemNeedsNutrition =>
      'Brak dopasowania w lokalnym katalogu USDA — wybierz produkt USDA lub wpisz wartości na 100 g.';

  @override
  String get mealItemPickUsda => 'Wybierz z USDA';

  @override
  String get mealValidationRequired => 'Pole wymagane.';

  @override
  String get mealValidationGrams => 'Wpisz gramy > 0 i <= 5000.';

  @override
  String get mealValidationNonNegative => 'Wpisz liczbę >= 0.';

  @override
  String get mealEditItemTooltip => 'Edytuj składnik';

  @override
  String get mealDeleteItemTooltip => 'Usuń składnik';

  @override
  String mealItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count składników',
      many: '$count składników',
      few: '$count składniki',
      one: '1 składnik',
    );
    return '$_temp0';
  }

  @override
  String get mealDetailTitle => 'Szczegóły posiłku';

  @override
  String get mealNotFound => 'Nie znaleziono posiłku.';

  @override
  String get mealEditButton => 'Edytuj';

  @override
  String get mealDeleteButton => 'Usuń';

  @override
  String get mealDeleteConfirmTitle => 'Usunąć posiłek?';

  @override
  String get mealDeleteConfirmBody =>
      'Ten posiłek oraz wszystkie jego składniki zostaną trwale usunięte z urządzenia.';

  @override
  String get mealDeletedMessage => 'Usunięto posiłek.';

  @override
  String get diaryTitle => 'Dziennik';

  @override
  String get diaryEmpty => 'Brak posiłków dla wybranej daty.';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsLanguageSection => 'Język';

  @override
  String get settingsLanguageSystem => 'Domyślny systemowy';

  @override
  String get settingsLanguagePolish => 'Polski';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsThemeSection => 'Wygląd';

  @override
  String get settingsThemeSystem => 'Systemowy';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsGoalsSection => 'Dzienne cele';

  @override
  String get settingsSaveGoals => 'Zapisz cele';

  @override
  String get settingsGoalsSaved => 'Cele zapisano lokalnie.';

  @override
  String get settingsDemoSection => 'Tryb demo i prywatność';

  @override
  String get settingsDemoSwitchTitle => 'Pokaż oznaczenie trybu demo';

  @override
  String get settingsDemoSwitchSubtitle =>
      'Lokalna baza SQLite i katalog USDA działają offline bez zapytań sieciowych.';

  @override
  String get settingsAiConsentTitle => 'Zgoda na wysyłanie zdjęć do AI';

  @override
  String get settingsAiConsentSubtitle =>
      'Zezwól na wysyłanie pomniejszonych zdjęć posiłków do Firebase AI Logic (Gemini Developer API).';

  @override
  String get settingsCrashlyticsConsentTitle =>
      'Anonimowe raporty awarii (Crashlytics)';

  @override
  String get settingsCrashlyticsConsentSubtitle =>
      'Opcjonalne i domyślnie wyłączone. Wysyła zanonimizowaną diagnostykę bez zdjęć, promptów i danych o posiłkach.';

  @override
  String get demoIngredientsTitle => 'Szacowane składniki';

  @override
  String get demoTotalsTitle =>
      'Podsumowanie odżywcze (z lokalnych wartości na 100 g)';

  @override
  String demoSourceLabel(String source) {
    return 'Źródło: $source';
  }

  @override
  String demoGramsValue(String grams) {
    return '$grams g';
  }

  @override
  String demoKcalValue(String kcal) {
    return '$kcal kcal';
  }

  @override
  String demoMacroSummary(String protein, String fat, String carbs) {
    return 'B $protein g • T $fat g • W $carbs g';
  }

  @override
  String get uncertaintyLow => 'Niska niepewność';

  @override
  String get uncertaintyMedium => 'Średnia niepewność';

  @override
  String get uncertaintyHigh => 'Wysoka niepewność';

  @override
  String get disclaimerNoMedicalAdvice =>
      'Wartości mają charakter szacunkowy i nie stanowią porady medycznej.';

  @override
  String get loadErrorGeneric => 'Nie udało się wczytać danych lokalnych.';
}
