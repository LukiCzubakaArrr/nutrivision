import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pl'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'NutriVision AI'**
  String get appTitle;

  /// No description provided for @demoBadge.
  ///
  /// In en, this message translates to:
  /// **'DEMO MODE • OFFLINE SAMPLE'**
  String get demoBadge;

  /// No description provided for @demoModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo Mode'**
  String get demoModeTitle;

  /// No description provided for @demoModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore sample meal estimation without network or API keys.'**
  String get demoModeSubtitle;

  /// No description provided for @demoOpenCta.
  ///
  /// In en, this message translates to:
  /// **'Open Demo Mode'**
  String get demoOpenCta;

  /// No description provided for @demoExitCta.
  ///
  /// In en, this message translates to:
  /// **'Exit Demo Mode'**
  String get demoExitCta;

  /// No description provided for @demoEditAndSaveCta.
  ///
  /// In en, this message translates to:
  /// **'Edit & save demo meal'**
  String get demoEditAndSaveCta;

  /// No description provided for @demoSampleSelectorLabel.
  ///
  /// In en, this message translates to:
  /// **'Choose sample meal'**
  String get demoSampleSelectorLabel;

  /// No description provided for @demoEstimateDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is an estimate. Review ingredients and portions.'**
  String get demoEstimateDisclaimer;

  /// No description provided for @demoOfflineNotice.
  ///
  /// In en, this message translates to:
  /// **'Runs completely offline on sample fixtures. No photos or data are sent.'**
  String get demoOfflineNotice;

  /// No description provided for @demoNoFakeAnalysisNotice.
  ///
  /// In en, this message translates to:
  /// **'Arbitrary photos are not faked as live AI in Demo Mode.'**
  String get demoNoFakeAnalysisNotice;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to NutriVision AI'**
  String get onboardingTitle;

  /// No description provided for @onboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Local-first nutrition diary with meal photo estimation. Your data stays on your device.'**
  String get onboardingSubtitle;

  /// No description provided for @onboardingStepInfo.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 2: Choose your language or explore Demo Mode.'**
  String get onboardingStepInfo;

  /// No description provided for @onboardingGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily goals (optional)'**
  String get onboardingGoalsTitle;

  /// No description provided for @onboardingGoalsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter manual targets or skip. No automatic diet prescriptions or medical advice.'**
  String get onboardingGoalsSubtitle;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingNext;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingSaveStart.
  ///
  /// In en, this message translates to:
  /// **'Save & Start'**
  String get onboardingSaveStart;

  /// No description provided for @onboardingStartDemo.
  ///
  /// In en, this message translates to:
  /// **'Try Demo Mode'**
  String get onboardingStartDemo;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip to Home'**
  String get onboardingSkip;

  /// No description provided for @onboardingLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get onboardingLanguageLabel;

  /// No description provided for @goalKcalLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily calorie goal (kcal, optional)'**
  String get goalKcalLabel;

  /// No description provided for @goalProteinLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein goal (g, optional)'**
  String get goalProteinLabel;

  /// No description provided for @goalFatLabel.
  ///
  /// In en, this message translates to:
  /// **'Fat goal (g, optional)'**
  String get goalFatLabel;

  /// No description provided for @goalCarbsLabel.
  ///
  /// In en, this message translates to:
  /// **'Carbs goal (g, optional)'**
  String get goalCarbsLabel;

  /// No description provided for @goalWaterLabel.
  ///
  /// In en, this message translates to:
  /// **'Water goal (ml, optional)'**
  String get goalWaterLabel;

  /// No description provided for @goalPositiveError.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive number or leave blank.'**
  String get goalPositiveError;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navDiary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get navDiary;

  /// No description provided for @navStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get navStats;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navAddMealTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add meal'**
  String get navAddMealTooltip;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeTitle;

  /// No description provided for @homeGoalSummary.
  ///
  /// In en, this message translates to:
  /// **'Daily calorie goal: {kcal} kcal'**
  String homeGoalSummary(String kcal);

  /// No description provided for @homeNoGoalSet.
  ///
  /// In en, this message translates to:
  /// **'No daily calorie goal set yet.'**
  String get homeNoGoalSet;

  /// No description provided for @homeOpenDemo.
  ///
  /// In en, this message translates to:
  /// **'Preview Demo Meal'**
  String get homeOpenDemo;

  /// No description provided for @homeGoToAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Meal'**
  String get homeGoToAdd;

  /// No description provided for @dashboardConsumedLabel.
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get dashboardConsumedLabel;

  /// No description provided for @dashboardRemainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get dashboardRemainingLabel;

  /// No description provided for @dashboardExceededLabel.
  ///
  /// In en, this message translates to:
  /// **'Over goal'**
  String get dashboardExceededLabel;

  /// No description provided for @dashboardGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal: {kcal} kcal'**
  String dashboardGoalLabel(String kcal);

  /// No description provided for @dashboardProteinLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get dashboardProteinLabel;

  /// No description provided for @dashboardFatLabel.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get dashboardFatLabel;

  /// No description provided for @dashboardCarbsLabel.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get dashboardCarbsLabel;

  /// No description provided for @dashboardMacroProgress.
  ///
  /// In en, this message translates to:
  /// **'{value} / {goal} g'**
  String dashboardMacroProgress(String value, String goal);

  /// No description provided for @dashboardMacroValue.
  ///
  /// In en, this message translates to:
  /// **'{value} g'**
  String dashboardMacroValue(String value);

  /// No description provided for @dashboardMealsHeader.
  ///
  /// In en, this message translates to:
  /// **'Meals on selected day'**
  String get dashboardMealsHeader;

  /// No description provided for @dashboardNoMeals.
  ///
  /// In en, this message translates to:
  /// **'No meals logged for this day yet.'**
  String get dashboardNoMeals;

  /// No description provided for @dashboardWaterTitle.
  ///
  /// In en, this message translates to:
  /// **'Hydration'**
  String get dashboardWaterTitle;

  /// No description provided for @dashboardWaterProgress.
  ///
  /// In en, this message translates to:
  /// **'{ml} / {goal} ml'**
  String dashboardWaterProgress(String ml, String goal);

  /// No description provided for @dashboardWaterValue.
  ///
  /// In en, this message translates to:
  /// **'{ml} ml'**
  String dashboardWaterValue(String ml);

  /// No description provided for @dashboardWaterStageNote.
  ///
  /// In en, this message translates to:
  /// **'Tap to manage hydration or add a portion.'**
  String get dashboardWaterStageNote;

  /// No description provided for @waterTitle.
  ///
  /// In en, this message translates to:
  /// **'Hydration'**
  String get waterTitle;

  /// No description provided for @waterQuickAddLabel.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get waterQuickAddLabel;

  /// No description provided for @waterQuickAmount.
  ///
  /// In en, this message translates to:
  /// **'+{ml} ml'**
  String waterQuickAmount(int ml);

  /// No description provided for @waterCustomLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom portion (ml)'**
  String get waterCustomLabel;

  /// No description provided for @waterAddCta.
  ///
  /// In en, this message translates to:
  /// **'Add water'**
  String get waterAddCta;

  /// No description provided for @waterUndoCta.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get waterUndoCta;

  /// No description provided for @waterAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'Added {ml} ml.'**
  String waterAddedMessage(int ml);

  /// No description provided for @waterValidationMl.
  ///
  /// In en, this message translates to:
  /// **'Enter ml > 0 and <= 10000.'**
  String get waterValidationMl;

  /// No description provided for @waterHistoryHeader.
  ///
  /// In en, this message translates to:
  /// **'Entries on selected day'**
  String get waterHistoryHeader;

  /// No description provided for @waterEmpty.
  ///
  /// In en, this message translates to:
  /// **'No water entries logged for this day.'**
  String get waterEmpty;

  /// No description provided for @waterDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete water entry'**
  String get waterDeleteTooltip;

  /// No description provided for @weightTitle.
  ///
  /// In en, this message translates to:
  /// **'Body Weight'**
  String get weightTitle;

  /// No description provided for @weightAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add measurement'**
  String get weightAddTitle;

  /// No description provided for @weightEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit measurement'**
  String get weightEditTitle;

  /// No description provided for @weightKgLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weightKgLabel;

  /// No description provided for @weightDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get weightDateLabel;

  /// No description provided for @weightSaveCta.
  ///
  /// In en, this message translates to:
  /// **'Save weight'**
  String get weightSaveCta;

  /// No description provided for @weightValidationKg.
  ///
  /// In en, this message translates to:
  /// **'Enter weight > 0 and <= 500 kg.'**
  String get weightValidationKg;

  /// No description provided for @weightLatestLabel.
  ///
  /// In en, this message translates to:
  /// **'Latest: {kg} kg'**
  String weightLatestLabel(String kg);

  /// No description provided for @weightTrendChartLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight trend across recorded days (missing days omitted)'**
  String get weightTrendChartLabel;

  /// No description provided for @weightEmpty.
  ///
  /// In en, this message translates to:
  /// **'No weight measurements recorded yet.'**
  String get weightEmpty;

  /// No description provided for @weightDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete measurement?'**
  String get weightDeleteConfirmTitle;

  /// No description provided for @weightDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This weight entry will be permanently removed.'**
  String get weightDeleteConfirmBody;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @statsWindow7Days.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get statsWindow7Days;

  /// No description provided for @statsWindow30Days.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get statsWindow30Days;

  /// No description provided for @statsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No meals, water, or weight entries in the last {days} days.'**
  String statsEmpty(int days);

  /// No description provided for @statsAveragesTitle.
  ///
  /// In en, this message translates to:
  /// **'Averages (days with entries only)'**
  String get statsAveragesTitle;

  /// No description provided for @statsDaysWithMeals.
  ///
  /// In en, this message translates to:
  /// **'{count} of {days} days with meals'**
  String statsDaysWithMeals(int count, int days);

  /// No description provided for @statsAvgKcal.
  ///
  /// In en, this message translates to:
  /// **'Avg kcal: {kcal} kcal'**
  String statsAvgKcal(String kcal);

  /// No description provided for @statsAvgMacros.
  ///
  /// In en, this message translates to:
  /// **'Avg macros: P {protein} g • F {fat} g • C {carbs} g'**
  String statsAvgMacros(String protein, String fat, String carbs);

  /// No description provided for @statsAvgWater.
  ///
  /// In en, this message translates to:
  /// **'Avg water ({count} days): {ml} ml'**
  String statsAvgWater(int count, String ml);

  /// No description provided for @statsNoWaterData.
  ///
  /// In en, this message translates to:
  /// **'No hydration logs in this window.'**
  String get statsNoWaterData;

  /// No description provided for @statsNoWeightData.
  ///
  /// In en, this message translates to:
  /// **'No weight logs in this window.'**
  String get statsNoWeightData;

  /// No description provided for @statsCaloriesChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily calories (missing days shown empty)'**
  String get statsCaloriesChartTitle;

  /// No description provided for @statsWaterChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily hydration (ml)'**
  String get statsWaterChartTitle;

  /// No description provided for @statsWeightChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight trend (kg)'**
  String get statsWeightChartTitle;

  /// No description provided for @statsOpenWater.
  ///
  /// In en, this message translates to:
  /// **'Hydration log'**
  String get statsOpenWater;

  /// No description provided for @statsOpenWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight log'**
  String get statsOpenWeight;

  /// No description provided for @settingsTrackingSection.
  ///
  /// In en, this message translates to:
  /// **'Tracking'**
  String get settingsTrackingSection;

  /// No description provided for @settingsResetButton.
  ///
  /// In en, this message translates to:
  /// **'Delete all local data'**
  String get settingsResetButton;

  /// No description provided for @settingsResetConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all local data?'**
  String get settingsResetConfirmTitle;

  /// No description provided for @settingsResetConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'All meals, ingredients, water logs, weight measurements, goals, and temporary files on this device will be permanently erased.'**
  String get settingsResetConfirmBody;

  /// No description provided for @settingsResetConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get settingsResetConfirmAction;

  /// No description provided for @settingsResetDoneMessage.
  ///
  /// In en, this message translates to:
  /// **'All local data removed.'**
  String get settingsResetDoneMessage;

  /// No description provided for @settingsStageNote.
  ///
  /// In en, this message translates to:
  /// **'No accounts, no ads, no cloud sync. All nutrition data stays locally on this device.'**
  String get settingsStageNote;

  /// No description provided for @dayPreviousTooltip.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get dayPreviousTooltip;

  /// No description provided for @dayNextTooltip.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get dayNextTooltip;

  /// No description provided for @dayTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dayTodayLabel;

  /// No description provided for @addMealTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Meal'**
  String get addMealTitle;

  /// No description provided for @addMealSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Take a photo, pick from gallery, log manually offline, or explore the 3 Demo samples.'**
  String get addMealSubtitle;

  /// No description provided for @addOptionCameraTitle.
  ///
  /// In en, this message translates to:
  /// **'Take Meal Photo'**
  String get addOptionCameraTitle;

  /// No description provided for @addOptionCameraDesc.
  ///
  /// In en, this message translates to:
  /// **'In-context camera preview with EXIF removal and local review.'**
  String get addOptionCameraDesc;

  /// No description provided for @addOptionGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get addOptionGalleryTitle;

  /// No description provided for @addOptionGalleryDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick an existing JPEG or PNG photo, normalized locally without saving.'**
  String get addOptionGalleryDesc;

  /// No description provided for @addOptionManualTitle.
  ///
  /// In en, this message translates to:
  /// **'Manual Entry (Offline)'**
  String get addOptionManualTitle;

  /// No description provided for @addOptionManualDesc.
  ///
  /// In en, this message translates to:
  /// **'Search the local USDA catalog or enter custom 100 g values.'**
  String get addOptionManualDesc;

  /// No description provided for @addOptionDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Sample Demo Meals (3 presets)'**
  String get addOptionDemoTitle;

  /// No description provided for @addOptionDemoDesc.
  ///
  /// In en, this message translates to:
  /// **'Inspect 3 offline demo meals, edit portions, and save as demo records.'**
  String get addOptionDemoDesc;

  /// No description provided for @captureTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal Photo'**
  String get captureTitle;

  /// No description provided for @capturePermissionContextTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera access'**
  String get capturePermissionContextTitle;

  /// No description provided for @capturePermissionContextBody.
  ///
  /// In en, this message translates to:
  /// **'NutriVision AI uses the camera only to preview your meal. Photos are stripped of EXIF metadata and never uploaded without your explicit consent.'**
  String get capturePermissionContextBody;

  /// No description provided for @captureGrantCameraCta.
  ///
  /// In en, this message translates to:
  /// **'Open camera'**
  String get captureGrantCameraCta;

  /// No description provided for @captureShutterCta.
  ///
  /// In en, this message translates to:
  /// **'Capture photo'**
  String get captureShutterCta;

  /// No description provided for @capturePermissionDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera permission unavailable'**
  String get capturePermissionDeniedTitle;

  /// No description provided for @capturePermissionDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Without camera access you can still choose a photo from your gallery or log ingredients manually offline.'**
  String get capturePermissionDeniedBody;

  /// No description provided for @captureUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera not available on this device'**
  String get captureUnavailableTitle;

  /// No description provided for @captureUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo from your gallery or continue with manual entry.'**
  String get captureUnavailableBody;

  /// No description provided for @captureOpenGalleryCta.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get captureOpenGalleryCta;

  /// No description provided for @captureManualFallbackCta.
  ///
  /// In en, this message translates to:
  /// **'Log manually instead'**
  String get captureManualFallbackCta;

  /// No description provided for @captureCancelledMessage.
  ///
  /// In en, this message translates to:
  /// **'Photo selection cancelled.'**
  String get captureCancelledMessage;

  /// No description provided for @captureInvalidImageError.
  ///
  /// In en, this message translates to:
  /// **'Could not use this file. Select a valid JPEG or PNG image up to 2 MB.'**
  String get captureInvalidImageError;

  /// No description provided for @previewTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo Preview'**
  String get previewTitle;

  /// No description provided for @previewSpecs.
  ///
  /// In en, this message translates to:
  /// **'{width}×{height} px • {kb} KB • EXIF removed'**
  String previewSpecs(int width, int height, String kb);

  /// No description provided for @previewOfflineAiNotice.
  ///
  /// In en, this message translates to:
  /// **'Live AI is currently disabled or unconfigured. Arbitrary photos are never faked as AI — continue to manual entry or try Demo Mode.'**
  String get previewOfflineAiNotice;

  /// No description provided for @previewRetakeCta.
  ///
  /// In en, this message translates to:
  /// **'Retake / change'**
  String get previewRetakeCta;

  /// No description provided for @previewContinueManualCta.
  ///
  /// In en, this message translates to:
  /// **'Continue to manual entry'**
  String get previewContinueManualCta;

  /// No description provided for @aiAnalyzeCta.
  ///
  /// In en, this message translates to:
  /// **'Analyze with AI'**
  String get aiAnalyzeCta;

  /// No description provided for @aiAnalyzingProgress.
  ///
  /// In en, this message translates to:
  /// **'Analyzing meal photo…'**
  String get aiAnalyzingProgress;

  /// No description provided for @aiRemainingAttempts.
  ///
  /// In en, this message translates to:
  /// **'Daily local AI attempts left: {remaining} / {limit}'**
  String aiRemainingAttempts(int remaining, int limit);

  /// No description provided for @aiConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Send photo for AI estimation?'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentBody.
  ///
  /// In en, this message translates to:
  /// **'This sends the resized photo (EXIF removed) to Firebase AI Logic (Gemini Developer API) solely to estimate meal ingredients and portions.\n\nDo not photograph people, faces, IDs, or sensitive documents. Depending on service plan terms, submitted inputs may be processed by Google.\n\nYou can cancel and log manually or use Demo Mode offline instead.'**
  String get aiConsentBody;

  /// No description provided for @aiConsentAccept.
  ///
  /// In en, this message translates to:
  /// **'I understand, analyze'**
  String get aiConsentAccept;

  /// No description provided for @aiConsentDecline.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get aiConsentDecline;

  /// No description provided for @aiErrorOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Try again when online or log manually.'**
  String get aiErrorOffline;

  /// No description provided for @aiErrorQuota.
  ///
  /// In en, this message translates to:
  /// **'AI usage limit reached. Try again later or log manually offline.'**
  String get aiErrorQuota;

  /// No description provided for @aiErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'Analysis timed out after 30 seconds. Check your connection or log manually.'**
  String get aiErrorTimeout;

  /// No description provided for @aiErrorNoFood.
  ///
  /// In en, this message translates to:
  /// **'No food was detected in this photo. Retake the photo or log manually.'**
  String get aiErrorNoFood;

  /// No description provided for @aiErrorInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'AI returned an unreadable response. Please retry or log manually.'**
  String get aiErrorInvalidResponse;

  /// No description provided for @aiErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Live AI analysis is currently unavailable. Use Demo Mode or manual entry.'**
  String get aiErrorUnavailable;

  /// No description provided for @aiErrorBlocked.
  ///
  /// In en, this message translates to:
  /// **'Analysis could not be completed for safety or consent reasons.'**
  String get aiErrorBlocked;

  /// No description provided for @aiErrorInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Image failed validation or an analysis is already running.'**
  String get aiErrorInvalidInput;

  /// No description provided for @aiErrorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unexpected analysis error. Please use manual entry.'**
  String get aiErrorUnknown;

  /// No description provided for @mealCategoryBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealCategoryBreakfast;

  /// No description provided for @mealCategoryLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealCategoryLunch;

  /// No description provided for @mealCategoryDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealCategoryDinner;

  /// No description provided for @mealCategorySnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get mealCategorySnack;

  /// No description provided for @mealSourceManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get mealSourceManual;

  /// No description provided for @mealSourceAi.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get mealSourceAi;

  /// No description provided for @mealSourceDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get mealSourceDemo;

  /// No description provided for @mealEditorTitleNew.
  ///
  /// In en, this message translates to:
  /// **'New Meal'**
  String get mealEditorTitleNew;

  /// No description provided for @mealEditorTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Meal'**
  String get mealEditorTitleEdit;

  /// No description provided for @mealTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Meal title'**
  String get mealTitleLabel;

  /// No description provided for @mealTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Chicken with rice'**
  String get mealTitleHint;

  /// No description provided for @mealCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get mealCategoryLabel;

  /// No description provided for @mealAddFromUsda.
  ///
  /// In en, this message translates to:
  /// **'Add from USDA catalog'**
  String get mealAddFromUsda;

  /// No description provided for @mealAddCustomItem.
  ///
  /// In en, this message translates to:
  /// **'Add custom food (100 g)'**
  String get mealAddCustomItem;

  /// No description provided for @mealSearchUsdaTitle.
  ///
  /// In en, this message translates to:
  /// **'Search local USDA catalog'**
  String get mealSearchUsdaTitle;

  /// No description provided for @mealSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search in English or Polish (e.g. chicken, ryż)'**
  String get mealSearchHint;

  /// No description provided for @mealSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matching foods in the local catalog.'**
  String get mealSearchEmpty;

  /// No description provided for @mealCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom food (values per 100 g)'**
  String get mealCustomTitle;

  /// No description provided for @mealItemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Ingredient name'**
  String get mealItemNameLabel;

  /// No description provided for @mealGramsLabel.
  ///
  /// In en, this message translates to:
  /// **'Portion weight (g)'**
  String get mealGramsLabel;

  /// No description provided for @mealKcal100gLabel.
  ///
  /// In en, this message translates to:
  /// **'Calories (kcal / 100 g)'**
  String get mealKcal100gLabel;

  /// No description provided for @mealProtein100gLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein (g / 100 g)'**
  String get mealProtein100gLabel;

  /// No description provided for @mealFat100gLabel.
  ///
  /// In en, this message translates to:
  /// **'Fat (g / 100 g)'**
  String get mealFat100gLabel;

  /// No description provided for @mealCarbs100gLabel.
  ///
  /// In en, this message translates to:
  /// **'Carbs (g / 100 g)'**
  String get mealCarbs100gLabel;

  /// No description provided for @mealAddItemCta.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get mealAddItemCta;

  /// No description provided for @mealUpdateItemCta.
  ///
  /// In en, this message translates to:
  /// **'Update ingredient'**
  String get mealUpdateItemCta;

  /// No description provided for @mealCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get mealCancel;

  /// No description provided for @mealSaveCta.
  ///
  /// In en, this message translates to:
  /// **'Save meal'**
  String get mealSaveCta;

  /// No description provided for @mealNeedsItemsError.
  ///
  /// In en, this message translates to:
  /// **'Add at least one ingredient before saving.'**
  String get mealNeedsItemsError;

  /// No description provided for @mealDraftIncompleteWarning.
  ///
  /// In en, this message translates to:
  /// **'Complete missing portion weights or USDA matches before saving.'**
  String get mealDraftIncompleteWarning;

  /// No description provided for @mealItemNeedsGrams.
  ///
  /// In en, this message translates to:
  /// **'Portion weight missing — tap Edit to enter grams.'**
  String get mealItemNeedsGrams;

  /// No description provided for @mealItemNeedsNutrition.
  ///
  /// In en, this message translates to:
  /// **'Not matched in local USDA catalog — pick USDA food or enter 100 g values.'**
  String get mealItemNeedsNutrition;

  /// No description provided for @mealItemPickUsda.
  ///
  /// In en, this message translates to:
  /// **'Pick USDA match'**
  String get mealItemPickUsda;

  /// No description provided for @mealValidationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get mealValidationRequired;

  /// No description provided for @mealValidationGrams.
  ///
  /// In en, this message translates to:
  /// **'Enter grams > 0 and <= 5000.'**
  String get mealValidationGrams;

  /// No description provided for @mealValidationNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Enter a number >= 0.'**
  String get mealValidationNonNegative;

  /// No description provided for @mealEditItemTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit ingredient'**
  String get mealEditItemTooltip;

  /// No description provided for @mealDeleteItemTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove ingredient'**
  String get mealDeleteItemTooltip;

  /// No description provided for @mealItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ingredient} other{{count} ingredients}}'**
  String mealItemsCount(int count);

  /// No description provided for @mealDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal Details'**
  String get mealDetailTitle;

  /// No description provided for @mealNotFound.
  ///
  /// In en, this message translates to:
  /// **'Meal not found.'**
  String get mealNotFound;

  /// No description provided for @mealEditButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get mealEditButton;

  /// No description provided for @mealDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get mealDeleteButton;

  /// No description provided for @mealDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete meal?'**
  String get mealDeleteConfirmTitle;

  /// No description provided for @mealDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This meal and all its ingredients will be permanently removed from this device.'**
  String get mealDeleteConfirmBody;

  /// No description provided for @mealDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Meal deleted.'**
  String get mealDeletedMessage;

  /// No description provided for @diaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get diaryTitle;

  /// No description provided for @diaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No meals logged for this date.'**
  String get diaryEmpty;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguagePolish.
  ///
  /// In en, this message translates to:
  /// **'Polski'**
  String get settingsLanguagePolish;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsThemeSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsThemeSection;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsGoalsSection.
  ///
  /// In en, this message translates to:
  /// **'Daily goals'**
  String get settingsGoalsSection;

  /// No description provided for @settingsSaveGoals.
  ///
  /// In en, this message translates to:
  /// **'Save goals'**
  String get settingsSaveGoals;

  /// No description provided for @settingsGoalsSaved.
  ///
  /// In en, this message translates to:
  /// **'Goals saved locally.'**
  String get settingsGoalsSaved;

  /// No description provided for @settingsDemoSection.
  ///
  /// In en, this message translates to:
  /// **'Demo & Privacy'**
  String get settingsDemoSection;

  /// No description provided for @settingsDemoSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Demo Mode badge'**
  String get settingsDemoSwitchTitle;

  /// No description provided for @settingsDemoSwitchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Offline SQLite storage and USDA catalog are active with zero network calls.'**
  String get settingsDemoSwitchSubtitle;

  /// No description provided for @settingsAiConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'AI photo upload consent'**
  String get settingsAiConsentTitle;

  /// No description provided for @settingsAiConsentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow sending resized meal photos to Firebase AI Logic (Gemini Developer API) when analyzing.'**
  String get settingsAiConsentSubtitle;

  /// No description provided for @settingsCrashlyticsConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Anonymous crash reports (Crashlytics)'**
  String get settingsCrashlyticsConsentTitle;

  /// No description provided for @settingsCrashlyticsConsentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional and disabled by default. Sends sanitized crash diagnostics without photos, prompts, or meal data.'**
  String get settingsCrashlyticsConsentSubtitle;

  /// No description provided for @demoIngredientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated ingredients'**
  String get demoIngredientsTitle;

  /// No description provided for @demoTotalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Nutrition totals (from local 100 g values)'**
  String get demoTotalsTitle;

  /// No description provided for @demoSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String demoSourceLabel(String source);

  /// No description provided for @demoGramsValue.
  ///
  /// In en, this message translates to:
  /// **'{grams} g'**
  String demoGramsValue(String grams);

  /// No description provided for @demoKcalValue.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal'**
  String demoKcalValue(String kcal);

  /// No description provided for @demoMacroSummary.
  ///
  /// In en, this message translates to:
  /// **'P {protein} g • F {fat} g • C {carbs} g'**
  String demoMacroSummary(String protein, String fat, String carbs);

  /// No description provided for @uncertaintyLow.
  ///
  /// In en, this message translates to:
  /// **'Low uncertainty'**
  String get uncertaintyLow;

  /// No description provided for @uncertaintyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium uncertainty'**
  String get uncertaintyMedium;

  /// No description provided for @uncertaintyHigh.
  ///
  /// In en, this message translates to:
  /// **'High uncertainty'**
  String get uncertaintyHigh;

  /// No description provided for @disclaimerNoMedicalAdvice.
  ///
  /// In en, this message translates to:
  /// **'Nutrition values are estimates, not medical advice.'**
  String get disclaimerNoMedicalAdvice;

  /// No description provided for @loadErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not load local data.'**
  String get loadErrorGeneric;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pl':
      return AppLocalizationsPl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
