import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:nutrivision/core/database/tables.dart';

part 'app_database.g.dart';

/// Local SQLite database managed by Drift (`docs/DATABASE.md`).
@DriftDatabase(
  tables: [
    SettingsTable,
    MealsTable,
    MealItemsTable,
    FoodsTable,
    WeightEntriesTable,
    WaterEntriesTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Opens the database with an explicit [QueryExecutor] (used in tests and custom setups).
  AppDatabase(super.executor);

  /// Opens the default on-device SQLite database via `drift_flutter`.
  AppDatabase.defaults() : super(driftDatabase(name: 'nutrivision_db'));

  static const int currentSchemaVersion = 3;

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(settingsTable, settingsTable.aiConsentGranted);
        await m.addColumn(settingsTable, settingsTable.aiAttemptDay);
        await m.addColumn(settingsTable, settingsTable.aiAttemptCount);
      }
      if (from < 3) {
        await m.addColumn(
          settingsTable,
          settingsTable.crashlyticsConsentGranted,
        );
      }
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
  );
}
