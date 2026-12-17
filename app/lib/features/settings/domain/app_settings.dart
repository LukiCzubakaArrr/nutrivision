/// Supported theme mode choices persisted locally.
enum AppThemePreference { system, light, dark }

/// Pure domain representation of persisted local user settings (`docs/DATABASE.md`).
final class AppSettings {
  const AppSettings({
    this.localeCode,
    this.theme = AppThemePreference.system,
    this.onboardingDone = false,
    this.kcalGoal,
    this.proteinGoalG,
    this.fatGoalG,
    this.carbsGoalG,
    this.waterGoalMl,
    this.aiConsentGranted = false,
    this.aiAttemptDay,
    this.aiAttemptCount = 0,
    this.crashlyticsConsentGranted = false,
  });

  final String? localeCode;
  final AppThemePreference theme;
  final bool onboardingDone;
  final double? kcalGoal;
  final double? proteinGoalG;
  final double? fatGoalG;
  final double? carbsGoalG;
  final int? waterGoalMl;
  final bool aiConsentGranted;
  final String? aiAttemptDay;
  final int aiAttemptCount;
  final bool crashlyticsConsentGranted;

  /// Number of local AI attempts already used on [localDay].
  int attemptsUsedOn(String localDay) =>
      aiAttemptDay == localDay ? aiAttemptCount : 0;

  AppSettings copyWith({
    String? localeCode,
    bool clearLocale = false,
    AppThemePreference? theme,
    bool? onboardingDone,
    double? kcalGoal,
    bool clearKcalGoal = false,
    double? proteinGoalG,
    bool clearProteinGoal = false,
    double? fatGoalG,
    bool clearFatGoal = false,
    double? carbsGoalG,
    bool clearCarbsGoal = false,
    int? waterGoalMl,
    bool clearWaterGoal = false,
    bool? aiConsentGranted,
    String? aiAttemptDay,
    bool clearAiAttemptDay = false,
    int? aiAttemptCount,
    bool? crashlyticsConsentGranted,
  }) {
    return AppSettings(
      localeCode: clearLocale ? null : (localeCode ?? this.localeCode),
      theme: theme ?? this.theme,
      onboardingDone: onboardingDone ?? this.onboardingDone,
      kcalGoal: clearKcalGoal ? null : (kcalGoal ?? this.kcalGoal),
      proteinGoalG: clearProteinGoal
          ? null
          : (proteinGoalG ?? this.proteinGoalG),
      fatGoalG: clearFatGoal ? null : (fatGoalG ?? this.fatGoalG),
      carbsGoalG: clearCarbsGoal ? null : (carbsGoalG ?? this.carbsGoalG),
      waterGoalMl: clearWaterGoal ? null : (waterGoalMl ?? this.waterGoalMl),
      aiConsentGranted: aiConsentGranted ?? this.aiConsentGranted,
      aiAttemptDay: clearAiAttemptDay
          ? null
          : (aiAttemptDay ?? this.aiAttemptDay),
      aiAttemptCount: aiAttemptCount ?? this.aiAttemptCount,
      crashlyticsConsentGranted:
          crashlyticsConsentGranted ?? this.crashlyticsConsentGranted,
    );
  }
}
