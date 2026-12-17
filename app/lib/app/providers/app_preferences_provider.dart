import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';

/// Immutable UI and persisted preferences state.
@immutable
final class AppPreferences {
  const AppPreferences({
    this.settings = const AppSettings(),
    this.demoBadgeVisible = true,
  });

  final AppSettings settings;
  final bool demoBadgeVisible;

  ThemeMode get themeMode => switch (settings.theme) {
    AppThemePreference.system => ThemeMode.system,
    AppThemePreference.light => ThemeMode.light,
    AppThemePreference.dark => ThemeMode.dark,
  };

  Locale? get locale =>
      settings.localeCode == null ? null : Locale(settings.localeCode!);

  bool get onboardingCompleted => settings.onboardingDone;

  AppPreferences copyWith({AppSettings? settings, bool? demoBadgeVisible}) {
    return AppPreferences(
      settings: settings ?? this.settings,
      demoBadgeVisible: demoBadgeVisible ?? this.demoBadgeVisible,
    );
  }
}

/// Manages theme, locale, onboarding completion, and goals backed by [SettingsRepository].
final class AppPreferencesNotifier extends Notifier<AppPreferences> {
  @override
  AppPreferences build() {
    final initial = ref.watch(initialAppSettingsProvider);
    return AppPreferences(settings: initial);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final pref = switch (mode) {
      ThemeMode.system => AppThemePreference.system,
      ThemeMode.light => AppThemePreference.light,
      ThemeMode.dark => AppThemePreference.dark,
    };
    final updated = state.settings.copyWith(theme: pref);
    await _persist(updated);
  }

  Future<void> setLocale(Locale? locale) async {
    final updated = locale == null
        ? state.settings.copyWith(clearLocale: true)
        : state.settings.copyWith(localeCode: locale.languageCode);
    await _persist(updated);
  }

  void setDemoBadgeVisible(bool visible) {
    state = state.copyWith(demoBadgeVisible: visible);
  }

  Future<void> completeOnboarding({
    double? kcalGoal,
    double? proteinGoalG,
    double? fatGoalG,
    double? carbsGoalG,
    int? waterGoalMl,
    bool updateGoals = false,
  }) async {
    var updated = state.settings.copyWith(onboardingDone: true);
    if (updateGoals) {
      updated = updated.copyWith(
        kcalGoal: kcalGoal,
        clearKcalGoal: kcalGoal == null,
        proteinGoalG: proteinGoalG,
        clearProteinGoal: proteinGoalG == null,
        fatGoalG: fatGoalG,
        clearFatGoal: fatGoalG == null,
        carbsGoalG: carbsGoalG,
        clearCarbsGoal: carbsGoalG == null,
        waterGoalMl: waterGoalMl,
        clearWaterGoal: waterGoalMl == null,
      );
    }
    await _persist(updated);
  }

  Future<void> saveGoals({
    double? kcalGoal,
    double? proteinGoalG,
    double? fatGoalG,
    double? carbsGoalG,
    int? waterGoalMl,
  }) async {
    final updated = state.settings.copyWith(
      kcalGoal: kcalGoal,
      clearKcalGoal: kcalGoal == null,
      proteinGoalG: proteinGoalG,
      clearProteinGoal: proteinGoalG == null,
      fatGoalG: fatGoalG,
      clearFatGoal: fatGoalG == null,
      carbsGoalG: carbsGoalG,
      clearCarbsGoal: carbsGoalG == null,
      waterGoalMl: waterGoalMl,
      clearWaterGoal: waterGoalMl == null,
    );
    await _persist(updated);
  }

  Future<void> setAiConsentGranted(bool granted) async {
    await _persist(state.settings.copyWith(aiConsentGranted: granted));
  }

  Future<void> setCrashlyticsConsentGranted(bool granted) async {
    await _persist(state.settings.copyWith(crashlyticsConsentGranted: granted));
    await ref.read(crashReporterProvider).setCollectionEnabled(granted);
  }

  Future<void> recordAiAttempt(String localDay) async {
    final nextCount = state.settings.attemptsUsedOn(localDay) + 1;
    await _persist(
      state.settings.copyWith(
        aiAttemptDay: localDay,
        aiAttemptCount: nextCount,
      ),
    );
  }

  Future<void> resetAllLocalData() async {
    await ref.read(settingsRepositoryProvider).resetAllLocalData();
    await ref.read(tempFileCleanerProvider).clearTemporaryFiles();
    await ref.read(crashReporterProvider).setCollectionEnabled(false);
    state = const AppPreferences();
  }

  Future<void> _persist(AppSettings updated) async {
    state = state.copyWith(settings: updated);
    await ref.read(settingsRepositoryProvider).save(updated);
  }
}

/// Riverpod provider for application preferences.
final appPreferencesProvider =
    NotifierProvider<AppPreferencesNotifier, AppPreferences>(
      AppPreferencesNotifier.new,
    );
