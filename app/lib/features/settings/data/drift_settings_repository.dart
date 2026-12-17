import 'package:drift/drift.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';
import 'package:nutrivision/features/settings/domain/settings_repository.dart';

/// Drift-backed singleton settings repository.
final class DriftSettingsRepository implements SettingsRepository {
  const DriftSettingsRepository(this._db);

  static const String singletonId = 'default';

  final AppDatabase _db;

  @override
  Future<AppSettings> load() async {
    final row = await (_db.select(
      _db.settingsTable,
    )..where((t) => t.id.equals(singletonId))).getSingleOrNull();
    return row == null ? const AppSettings() : _mapRow(row);
  }

  @override
  Stream<AppSettings> watch() {
    return (_db.select(_db.settingsTable)
          ..where((t) => t.id.equals(singletonId)))
        .watchSingleOrNull()
        .map((row) => row == null ? const AppSettings() : _mapRow(row));
  }

  @override
  Future<void> save(AppSettings settings) async {
    await _db
        .into(_db.settingsTable)
        .insertOnConflictUpdate(
          SettingsTableCompanion.insert(
            id: singletonId,
            locale: Value(settings.localeCode),
            theme: Value(settings.theme.name),
            onboardingDone: Value(settings.onboardingDone),
            kcalGoal: Value(settings.kcalGoal),
            proteinGoalG: Value(settings.proteinGoalG),
            fatGoalG: Value(settings.fatGoalG),
            carbsGoalG: Value(settings.carbsGoalG),
            waterGoalMl: Value(settings.waterGoalMl),
            aiConsentGranted: Value(settings.aiConsentGranted),
            aiAttemptDay: Value(settings.aiAttemptDay),
            aiAttemptCount: Value(settings.aiAttemptCount),
            crashlyticsConsentGranted: Value(
              settings.crashlyticsConsentGranted,
            ),
          ),
        );
  }

  @override
  Future<void> resetAllLocalData() async {
    await _db.transaction(() async {
      await _db.delete(_db.mealItemsTable).go();
      await _db.delete(_db.mealsTable).go();
      await _db.delete(_db.weightEntriesTable).go();
      await _db.delete(_db.waterEntriesTable).go();
      await _db.delete(_db.settingsTable).go();
    });
  }

  AppSettings _mapRow(SettingsRow row) {
    final theme = AppThemePreference.values.firstWhere(
      (e) => e.name == row.theme,
      orElse: () => AppThemePreference.system,
    );
    return AppSettings(
      localeCode: row.locale,
      theme: theme,
      onboardingDone: row.onboardingDone,
      kcalGoal: row.kcalGoal,
      proteinGoalG: row.proteinGoalG,
      fatGoalG: row.fatGoalG,
      carbsGoalG: row.carbsGoalG,
      waterGoalMl: row.waterGoalMl,
      aiConsentGranted: row.aiConsentGranted,
      aiAttemptDay: row.aiAttemptDay,
      aiAttemptCount: row.aiAttemptCount,
      crashlyticsConsentGranted: row.crashlyticsConsentGranted,
    );
  }
}
