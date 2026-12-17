// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NutriVision AI';

  @override
  String get demoBadge => 'DEMO MODE • OFFLINE SAMPLE';

  @override
  String get demoModeTitle => 'Demo Mode';

  @override
  String get demoModeSubtitle =>
      'Explore sample meal estimation without network or API keys.';

  @override
  String get demoOpenCta => 'Open Demo Mode';

  @override
  String get demoExitCta => 'Exit Demo Mode';

  @override
  String get demoEditAndSaveCta => 'Edit & save demo meal';

  @override
  String get demoSampleSelectorLabel => 'Choose sample meal';

  @override
  String get demoEstimateDisclaimer =>
      'This is an estimate. Review ingredients and portions.';

  @override
  String get demoOfflineNotice =>
      'Runs completely offline on sample fixtures. No photos or data are sent.';

  @override
  String get demoNoFakeAnalysisNotice =>
      'Arbitrary photos are not faked as live AI in Demo Mode.';

  @override
  String get onboardingTitle => 'Welcome to NutriVision AI';

  @override
  String get onboardingSubtitle =>
      'Local-first nutrition diary with meal photo estimation. Your data stays on your device.';

  @override
  String get onboardingStepInfo =>
      'Step 1 of 2: Choose your language or explore Demo Mode.';

  @override
  String get onboardingGoalsTitle => 'Daily goals (optional)';

  @override
  String get onboardingGoalsSubtitle =>
      'Enter manual targets or skip. No automatic diet prescriptions or medical advice.';

  @override
  String get onboardingNext => 'Continue';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingSaveStart => 'Save & Start';

  @override
  String get onboardingStartDemo => 'Try Demo Mode';

  @override
  String get onboardingSkip => 'Skip to Home';

  @override
  String get onboardingLanguageLabel => 'Language';

  @override
  String get goalKcalLabel => 'Daily calorie goal (kcal, optional)';

  @override
  String get goalProteinLabel => 'Protein goal (g, optional)';

  @override
  String get goalFatLabel => 'Fat goal (g, optional)';

  @override
  String get goalCarbsLabel => 'Carbs goal (g, optional)';

  @override
  String get goalWaterLabel => 'Water goal (ml, optional)';

  @override
  String get goalPositiveError => 'Enter a positive number or leave blank.';

  @override
  String get navHome => 'Home';

  @override
  String get navDiary => 'Diary';

  @override
  String get navStats => 'Stats';

  @override
  String get navSettings => 'Settings';

  @override
  String get navAddMealTooltip => 'Add meal';

  @override
  String get homeTitle => 'Today';

  @override
  String homeGoalSummary(String kcal) {
    return 'Daily calorie goal: $kcal kcal';
  }

  @override
  String get homeNoGoalSet => 'No daily calorie goal set yet.';

  @override
  String get homeOpenDemo => 'Preview Demo Meal';

  @override
  String get homeGoToAdd => 'Add Meal';

  @override
  String get dashboardConsumedLabel => 'Consumed';

  @override
  String get dashboardRemainingLabel => 'Remaining';

  @override
  String get dashboardExceededLabel => 'Over goal';

  @override
  String dashboardGoalLabel(String kcal) {
    return 'Goal: $kcal kcal';
  }

  @override
  String get dashboardProteinLabel => 'Protein';

  @override
  String get dashboardFatLabel => 'Fat';

  @override
  String get dashboardCarbsLabel => 'Carbs';

  @override
  String dashboardMacroProgress(String value, String goal) {
    return '$value / $goal g';
  }

  @override
  String dashboardMacroValue(String value) {
    return '$value g';
  }

  @override
  String get dashboardMealsHeader => 'Meals on selected day';

  @override
  String get dashboardNoMeals => 'No meals logged for this day yet.';

  @override
  String get dashboardWaterTitle => 'Hydration';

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
      'Tap to manage hydration or add a portion.';

  @override
  String get waterTitle => 'Hydration';

  @override
  String get waterQuickAddLabel => 'Quick add';

  @override
  String waterQuickAmount(int ml) {
    return '+$ml ml';
  }

  @override
  String get waterCustomLabel => 'Custom portion (ml)';

  @override
  String get waterAddCta => 'Add water';

  @override
  String get waterUndoCta => 'Undo';

  @override
  String waterAddedMessage(int ml) {
    return 'Added $ml ml.';
  }

  @override
  String get waterValidationMl => 'Enter ml > 0 and <= 10000.';

  @override
  String get waterHistoryHeader => 'Entries on selected day';

  @override
  String get waterEmpty => 'No water entries logged for this day.';

  @override
  String get waterDeleteTooltip => 'Delete water entry';

  @override
  String get weightTitle => 'Body Weight';

  @override
  String get weightAddTitle => 'Add measurement';

  @override
  String get weightEditTitle => 'Edit measurement';

  @override
  String get weightKgLabel => 'Weight (kg)';

  @override
  String get weightDateLabel => 'Date';

  @override
  String get weightSaveCta => 'Save weight';

  @override
  String get weightValidationKg => 'Enter weight > 0 and <= 500 kg.';

  @override
  String weightLatestLabel(String kg) {
    return 'Latest: $kg kg';
  }

  @override
  String get weightTrendChartLabel =>
      'Weight trend across recorded days (missing days omitted)';

  @override
  String get weightEmpty => 'No weight measurements recorded yet.';

  @override
  String get weightDeleteConfirmTitle => 'Delete measurement?';

  @override
  String get weightDeleteConfirmBody =>
      'This weight entry will be permanently removed.';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsWindow7Days => '7 days';

  @override
  String get statsWindow30Days => '30 days';

  @override
  String statsEmpty(int days) {
    return 'No meals, water, or weight entries in the last $days days.';
  }

  @override
  String get statsAveragesTitle => 'Averages (days with entries only)';

  @override
  String statsDaysWithMeals(int count, int days) {
    return '$count of $days days with meals';
  }

  @override
  String statsAvgKcal(String kcal) {
    return 'Avg kcal: $kcal kcal';
  }

  @override
  String statsAvgMacros(String protein, String fat, String carbs) {
    return 'Avg macros: P $protein g • F $fat g • C $carbs g';
  }

  @override
  String statsAvgWater(int count, String ml) {
    return 'Avg water ($count days): $ml ml';
  }

  @override
  String get statsNoWaterData => 'No hydration logs in this window.';

  @override
  String get statsNoWeightData => 'No weight logs in this window.';

  @override
  String get statsCaloriesChartTitle =>
      'Daily calories (missing days shown empty)';

  @override
  String get statsWaterChartTitle => 'Daily hydration (ml)';

  @override
  String get statsWeightChartTitle => 'Weight trend (kg)';

  @override
  String get statsOpenWater => 'Hydration log';

  @override
  String get statsOpenWeight => 'Weight log';

  @override
  String get settingsTrackingSection => 'Tracking';

  @override
  String get settingsResetButton => 'Delete all local data';

  @override
  String get settingsResetConfirmTitle => 'Delete all local data?';

  @override
  String get settingsResetConfirmBody =>
      'All meals, ingredients, water logs, weight measurements, goals, and temporary files on this device will be permanently erased.';

  @override
  String get settingsResetConfirmAction => 'Delete everything';

  @override
  String get settingsResetDoneMessage => 'All local data removed.';

  @override
  String get settingsStageNote =>
      'No accounts, no ads, no cloud sync. All nutrition data stays locally on this device.';

  @override
  String get dayPreviousTooltip => 'Previous day';

  @override
  String get dayNextTooltip => 'Next day';

  @override
  String get dayTodayLabel => 'Today';

  @override
  String get addMealTitle => 'Add Meal';

  @override
  String get addMealSubtitle =>
      'Take a photo, pick from gallery, log manually offline, or explore the 3 Demo samples.';

  @override
  String get addOptionCameraTitle => 'Take Meal Photo';

  @override
  String get addOptionCameraDesc =>
      'In-context camera preview with EXIF removal and local review.';

  @override
  String get addOptionGalleryTitle => 'Choose from Gallery';

  @override
  String get addOptionGalleryDesc =>
      'Pick an existing JPEG or PNG photo, normalized locally without saving.';

  @override
  String get addOptionManualTitle => 'Manual Entry (Offline)';

  @override
  String get addOptionManualDesc =>
      'Search the local USDA catalog or enter custom 100 g values.';

  @override
  String get addOptionDemoTitle => 'Sample Demo Meals (3 presets)';

  @override
  String get addOptionDemoDesc =>
      'Inspect 3 offline demo meals, edit portions, and save as demo records.';

  @override
  String get captureTitle => 'Meal Photo';

  @override
  String get capturePermissionContextTitle => 'Camera access';

  @override
  String get capturePermissionContextBody =>
      'NutriVision AI uses the camera only to preview your meal. Photos are stripped of EXIF metadata and never uploaded without your explicit consent.';

  @override
  String get captureGrantCameraCta => 'Open camera';

  @override
  String get captureShutterCta => 'Capture photo';

  @override
  String get capturePermissionDeniedTitle => 'Camera permission unavailable';

  @override
  String get capturePermissionDeniedBody =>
      'Without camera access you can still choose a photo from your gallery or log ingredients manually offline.';

  @override
  String get captureUnavailableTitle => 'Camera not available on this device';

  @override
  String get captureUnavailableBody =>
      'Choose a photo from your gallery or continue with manual entry.';

  @override
  String get captureOpenGalleryCta => 'Choose from gallery';

  @override
  String get captureManualFallbackCta => 'Log manually instead';

  @override
  String get captureCancelledMessage => 'Photo selection cancelled.';

  @override
  String get captureInvalidImageError =>
      'Could not use this file. Select a valid JPEG or PNG image up to 2 MB.';

  @override
  String get previewTitle => 'Photo Preview';

  @override
  String previewSpecs(int width, int height, String kb) {
    return '$width×$height px • $kb KB • EXIF removed';
  }

  @override
  String get previewOfflineAiNotice =>
      'Live AI is currently disabled or unconfigured. Arbitrary photos are never faked as AI — continue to manual entry or try Demo Mode.';

  @override
  String get previewRetakeCta => 'Retake / change';

  @override
  String get previewContinueManualCta => 'Continue to manual entry';

  @override
  String get aiAnalyzeCta => 'Analyze with AI';

  @override
  String get aiAnalyzingProgress => 'Analyzing meal photo…';

  @override
  String aiRemainingAttempts(int remaining, int limit) {
    return 'Daily local AI attempts left: $remaining / $limit';
  }

  @override
  String get aiConsentTitle => 'Send photo for AI estimation?';

  @override
  String get aiConsentBody =>
      'This sends the resized photo (EXIF removed) to Firebase AI Logic (Gemini Developer API) solely to estimate meal ingredients and portions.\n\nDo not photograph people, faces, IDs, or sensitive documents. Depending on service plan terms, submitted inputs may be processed by Google.\n\nYou can cancel and log manually or use Demo Mode offline instead.';

  @override
  String get aiConsentAccept => 'I understand, analyze';

  @override
  String get aiConsentDecline => 'Cancel';

  @override
  String get aiErrorOffline =>
      'No internet connection. Try again when online or log manually.';

  @override
  String get aiErrorQuota =>
      'AI usage limit reached. Try again later or log manually offline.';

  @override
  String get aiErrorTimeout =>
      'Analysis timed out after 30 seconds. Check your connection or log manually.';

  @override
  String get aiErrorNoFood =>
      'No food was detected in this photo. Retake the photo or log manually.';

  @override
  String get aiErrorInvalidResponse =>
      'AI returned an unreadable response. Please retry or log manually.';

  @override
  String get aiErrorUnavailable =>
      'Live AI analysis is currently unavailable. Use Demo Mode or manual entry.';

  @override
  String get aiErrorBlocked =>
      'Analysis could not be completed for safety or consent reasons.';

  @override
  String get aiErrorInvalidInput =>
      'Image failed validation or an analysis is already running.';

  @override
  String get aiErrorUnknown =>
      'Unexpected analysis error. Please use manual entry.';

  @override
  String get mealCategoryBreakfast => 'Breakfast';

  @override
  String get mealCategoryLunch => 'Lunch';

  @override
  String get mealCategoryDinner => 'Dinner';

  @override
  String get mealCategorySnack => 'Snack';

  @override
  String get mealSourceManual => 'Manual';

  @override
  String get mealSourceAi => 'AI';

  @override
  String get mealSourceDemo => 'Demo';

  @override
  String get mealEditorTitleNew => 'New Meal';

  @override
  String get mealEditorTitleEdit => 'Edit Meal';

  @override
  String get mealTitleLabel => 'Meal title';

  @override
  String get mealTitleHint => 'e.g. Chicken with rice';

  @override
  String get mealCategoryLabel => 'Category';

  @override
  String get mealAddFromUsda => 'Add from USDA catalog';

  @override
  String get mealAddCustomItem => 'Add custom food (100 g)';

  @override
  String get mealSearchUsdaTitle => 'Search local USDA catalog';

  @override
  String get mealSearchHint =>
      'Search in English or Polish (e.g. chicken, ryż)';

  @override
  String get mealSearchEmpty => 'No matching foods in the local catalog.';

  @override
  String get mealCustomTitle => 'Custom food (values per 100 g)';

  @override
  String get mealItemNameLabel => 'Ingredient name';

  @override
  String get mealGramsLabel => 'Portion weight (g)';

  @override
  String get mealKcal100gLabel => 'Calories (kcal / 100 g)';

  @override
  String get mealProtein100gLabel => 'Protein (g / 100 g)';

  @override
  String get mealFat100gLabel => 'Fat (g / 100 g)';

  @override
  String get mealCarbs100gLabel => 'Carbs (g / 100 g)';

  @override
  String get mealAddItemCta => 'Add ingredient';

  @override
  String get mealUpdateItemCta => 'Update ingredient';

  @override
  String get mealCancel => 'Cancel';

  @override
  String get mealSaveCta => 'Save meal';

  @override
  String get mealNeedsItemsError =>
      'Add at least one ingredient before saving.';

  @override
  String get mealDraftIncompleteWarning =>
      'Complete missing portion weights or USDA matches before saving.';

  @override
  String get mealItemNeedsGrams =>
      'Portion weight missing — tap Edit to enter grams.';

  @override
  String get mealItemNeedsNutrition =>
      'Not matched in local USDA catalog — pick USDA food or enter 100 g values.';

  @override
  String get mealItemPickUsda => 'Pick USDA match';

  @override
  String get mealValidationRequired => 'This field is required.';

  @override
  String get mealValidationGrams => 'Enter grams > 0 and <= 5000.';

  @override
  String get mealValidationNonNegative => 'Enter a number >= 0.';

  @override
  String get mealEditItemTooltip => 'Edit ingredient';

  @override
  String get mealDeleteItemTooltip => 'Remove ingredient';

  @override
  String mealItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredients',
      one: '1 ingredient',
    );
    return '$_temp0';
  }

  @override
  String get mealDetailTitle => 'Meal Details';

  @override
  String get mealNotFound => 'Meal not found.';

  @override
  String get mealEditButton => 'Edit';

  @override
  String get mealDeleteButton => 'Delete';

  @override
  String get mealDeleteConfirmTitle => 'Delete meal?';

  @override
  String get mealDeleteConfirmBody =>
      'This meal and all its ingredients will be permanently removed from this device.';

  @override
  String get mealDeletedMessage => 'Meal deleted.';

  @override
  String get diaryTitle => 'Diary';

  @override
  String get diaryEmpty => 'No meals logged for this date.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get settingsLanguagePolish => 'Polski';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsThemeSection => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsGoalsSection => 'Daily goals';

  @override
  String get settingsSaveGoals => 'Save goals';

  @override
  String get settingsGoalsSaved => 'Goals saved locally.';

  @override
  String get settingsDemoSection => 'Demo & Privacy';

  @override
  String get settingsDemoSwitchTitle => 'Show Demo Mode badge';

  @override
  String get settingsDemoSwitchSubtitle =>
      'Offline SQLite storage and USDA catalog are active with zero network calls.';

  @override
  String get settingsAiConsentTitle => 'AI photo upload consent';

  @override
  String get settingsAiConsentSubtitle =>
      'Allow sending resized meal photos to Firebase AI Logic (Gemini Developer API) when analyzing.';

  @override
  String get settingsCrashlyticsConsentTitle =>
      'Anonymous crash reports (Crashlytics)';

  @override
  String get settingsCrashlyticsConsentSubtitle =>
      'Optional and disabled by default. Sends sanitized crash diagnostics without photos, prompts, or meal data.';

  @override
  String get demoIngredientsTitle => 'Estimated ingredients';

  @override
  String get demoTotalsTitle => 'Nutrition totals (from local 100 g values)';

  @override
  String demoSourceLabel(String source) {
    return 'Source: $source';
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
    return 'P $protein g • F $fat g • C $carbs g';
  }

  @override
  String get uncertaintyLow => 'Low uncertainty';

  @override
  String get uncertaintyMedium => 'Medium uncertainty';

  @override
  String get uncertaintyHigh => 'High uncertainty';

  @override
  String get disclaimerNoMedicalAdvice =>
      'Nutrition values are estimates, not medical advice.';

  @override
  String get loadErrorGeneric => 'Could not load local data.';
}
