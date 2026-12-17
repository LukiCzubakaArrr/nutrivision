import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/database/food_catalog_seeder.dart';
import 'package:nutrivision/features/meal/data/drift_meal_repository.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/settings/data/drift_settings_repository.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  group('AppDatabase & Drift repositories', () {
    late AppDatabase db;
    late DriftMealRepository mealRepo;
    late DriftFoodCatalogRepository foodRepo;
    late DriftSettingsRepository settingsRepo;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      mealRepo = DriftMealRepository(db);
      foodRepo = DriftFoodCatalogRepository(db);
      settingsRepo = DriftSettingsRepository(db);
    });

    tearDown(() async {
      await db.close();
    });

    test('enforces foreign keys and schema integrity at version 3', () async {
      final fk = await db.customSelect('PRAGMA foreign_keys;').getSingle();
      expect(fk.read<int>('foreign_keys'), 1);

      final userVer = await db.customSelect('PRAGMA user_version;').getSingle();
      expect(userVer.read<int>('user_version'), 3);

      final integrity = await db
          .customSelect('PRAGMA integrity_check;')
          .getSingle();
      expect(integrity.read<String>('integrity_check'), 'ok');

      // Inserting a meal_item with a missing meal_id must fail due to FK.
      await expectLater(
        () => db
            .into(db.mealItemsTable)
            .insert(
              MealItemsTableCompanion.insert(
                id: 'orphan-1',
                mealId: 'missing-meal',
                name: 'Orphan',
                grams: 100,
                kcal100g: 100,
                protein100g: 10,
                fat100g: 1,
                carbs100g: 10,
                nutritionSource: 'manual',
                position: 0,
              ),
            ),
        throwsA(isA<SqliteException>()),
      );
    });

    test(
      'seeds bundled USDA core catalog idempotently and searches PL/EN',
      () async {
        final jsonStr = await File('assets/foods/usda_core_v1.json')
            .readAsString();
        final now = DateTime.utc(2026, 12, 9, 20, 0);

        final count1 = await FoodCatalogSeeder(db)
            .seedFromJsonString(jsonStr, nowUtc: now);
        final count2 = await FoodCatalogSeeder(db)
            .seedFromJsonString(jsonStr, nowUtc: now);

        expect(count1, greaterThanOrEqualTo(25));
        expect(count2, count1);
        expect(await foodRepo.count(), count1);

        final plMatches = await foodRepo.search('kurczaka');
        expect(plMatches, isNotEmpty);
        expect(plMatches.first.externalId, isNotNull);

        final enMatches = await foodRepo.search('broccoli');
        expect(enMatches, isNotEmpty);
      },
    );

    test(
      'saves meal atomically, cascades on delete, and preserves 100g snapshots',
      () async {
        final jsonStr = await File('assets/foods/usda_core_v1.json')
            .readAsString();
        await FoodCatalogSeeder(db)
            .seedFromJsonString(jsonStr, nowUtc: DateTime.utc(2026, 12, 9));

        final chicken = await foodRepo.getById('usda_171477');
        expect(chicken, isNotNull);

        final now = DateTime.utc(2026, 12, 9, 12, 30);
        final meal = MealRecord(
          id: 'meal-1',
          title: 'Lunch',
          category: MealCategory.lunch,
          eatenAtUtc: now,
          localDay: '2026-12-09',
          source: MealSource.manual,
          createdAtUtc: now,
          updatedAtUtc: now,
          items: [
            MealItem(
              id: 'item-1',
              mealId: 'meal-1',
              name: chicken!.namePl,
              grams: 150,
              kcal100g: chicken.kcal100g,
              protein100g: chicken.protein100g,
              fat100g: chicken.fat100g,
              carbs100g: chicken.carbs100g,
              foodId: chicken.id,
              nutritionSource: chicken.provenance,
              position: 0,
            ),
          ],
        );

        await mealRepo.saveMeal(meal);

        // Modify/delete catalog entry; historical meal item snapshot must remain intact.
        await (db.delete(
          db.foodsTable,
        )..where((f) => f.id.equals('usda_171477'))).go();

        final loaded = await mealRepo.getMealById('meal-1');
        expect(loaded, isNotNull);
        expect(loaded!.items.single.kcal100g, 165.0);
        expect(loaded.totals.kcal, closeTo(247.5, 0.001));

        // Cascade delete removes meal_items automatically.
        await mealRepo.deleteMeal('meal-1');
        expect(await mealRepo.getMealById('meal-1'), isNull);
        final remainingItems = await db.select(db.mealItemsTable).get();
        expect(remainingItems, isEmpty);
      },
    );

    test('rolls back transaction cleanly on failure', () async {
      final now = DateTime.utc(2026, 12, 9, 12, 0);
      await expectLater(
        () => db.transaction(() async {
          await db
              .into(db.mealsTable)
              .insert(
                MealsTableCompanion.insert(
                  id: 'tx-meal',
                  title: 'Rollback test',
                  category: 'snack',
                  eatenAtUtc: now.toIso8601String(),
                  localDay: '2026-12-09',
                  source: 'manual',
                  createdAt: now.toIso8601String(),
                  updatedAt: now.toIso8601String(),
                ),
              );
          throw StateError('Simulated mid-transaction failure');
        }),
        throwsStateError,
      );

      expect(await mealRepo.getMealById('tx-meal'), isNull);
    });

    test(
      'persists settings and meals across database close and reopen',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'nutrivision_db_',
        );
        final dbFile = File('${tempDir.path}/test.sqlite');
        try {
          final db1 = AppDatabase(NativeDatabase(dbFile));
          final settings1 = DriftSettingsRepository(db1);
          final meals1 = DriftMealRepository(db1);

          await settings1.save(
            const AppSettings(
              localeCode: 'pl',
              theme: AppThemePreference.dark,
              onboardingDone: true,
              kcalGoal: 2200,
              proteinGoalG: 140,
              waterGoalMl: 2500,
            ),
          );

          final now = DateTime.utc(2026, 12, 9, 18, 0);
          await meals1.saveMeal(
            MealRecord(
              id: 'persist-meal',
              title: 'Dinner',
              category: MealCategory.dinner,
              eatenAtUtc: now,
              localDay: '2026-12-09',
              source: MealSource.manual,
              createdAtUtc: now,
              updatedAtUtc: now,
              items: const [
                MealItem(
                  id: 'persist-item',
                  mealId: 'persist-meal',
                  name: 'Rice',
                  grams: 200,
                  kcal100g: 130,
                  protein100g: 2.69,
                  fat100g: 0.28,
                  carbs100g: 28.2,
                  nutritionSource: 'USDA',
                  position: 0,
                ),
              ],
            ),
          );
          await db1.close();

          final db2 = AppDatabase(NativeDatabase(dbFile));
          final settings2 = DriftSettingsRepository(db2);
          final meals2 = DriftMealRepository(db2);

          final reloadedSettings = await settings2.load();
          expect(reloadedSettings.localeCode, 'pl');
          expect(reloadedSettings.theme, AppThemePreference.dark);
          expect(reloadedSettings.onboardingDone, isTrue);
          expect(reloadedSettings.kcalGoal, 2200);
          expect(reloadedSettings.proteinGoalG, 140);
          expect(reloadedSettings.waterGoalMl, 2500);

          final reloadedMeals = await meals2.getMealsForDay('2026-12-09');
          expect(reloadedMeals.length, 1);
          expect(reloadedMeals.single.totals.kcal, closeTo(260.0, 0.001));

          await settings2.resetAllLocalData();
          expect(await meals2.getMealsForDay('2026-12-09'), isEmpty);
          expect((await settings2.load()).onboardingDone, isFalse);
          await db2.close();
        } finally {
          if (tempDir.existsSync()) {
            tempDir.deleteSync(recursive: true);
          }
        }
      },
    );

    test('supports settings CRUD and transactional reset', () async {
      const initial = AppSettings(
        localeCode: 'en',
        theme: AppThemePreference.light,
        onboardingDone: true,
        kcalGoal: 1850,
      );
      await settingsRepo.save(initial);
      final loaded = await settingsRepo.load();
      expect(loaded.kcalGoal, 1850);
      expect(loaded.onboardingDone, isTrue);

      await settingsRepo.resetAllLocalData();
      final afterReset = await settingsRepo.load();
      expect(afterReset.onboardingDone, isFalse);
      expect(afterReset.kcalGoal, isNull);
    });

    test('migrates v1 SQLite database to v2 preserving existing data', () async {
      final tempDir = Directory.systemTemp.createTempSync('nutrivision_mig_');
      final dbFile = File('${tempDir.path}/v1.sqlite');
      try {
        final raw = raw_sqlite.sqlite3.open(dbFile.path);
        raw.execute('''
          CREATE TABLE settings (
            id TEXT NOT NULL PRIMARY KEY,
            locale TEXT NULL,
            theme TEXT NOT NULL DEFAULT 'system',
            onboarding_done INTEGER NOT NULL DEFAULT 0,
            kcal_goal REAL NULL,
            protein_goal_g REAL NULL,
            fat_goal_g REAL NULL,
            carbs_goal_g REAL NULL,
            water_goal_ml INTEGER NULL
          );
          CREATE TABLE meals (
            id TEXT NOT NULL PRIMARY KEY,
            title TEXT NOT NULL,
            category TEXT NOT NULL,
            eaten_at_utc TEXT NOT NULL,
            local_day TEXT NOT NULL,
            source TEXT NOT NULL,
            created_at TEXT NOT NULL,
            updated_at TEXT NOT NULL
          );
          CREATE TABLE meal_items (
            id TEXT NOT NULL PRIMARY KEY,
            meal_id TEXT NOT NULL REFERENCES meals(id) ON DELETE CASCADE,
            name TEXT NOT NULL,
            grams REAL NOT NULL,
            kcal100g REAL NOT NULL,
            protein100g REAL NOT NULL,
            fat100g REAL NOT NULL,
            carbs100g REAL NOT NULL,
            food_id TEXT NULL,
            nutrition_source TEXT NOT NULL,
            position INTEGER NOT NULL
          );
          CREATE TABLE foods (
            id TEXT NOT NULL PRIMARY KEY,
            name_pl TEXT NOT NULL,
            name_en TEXT NOT NULL,
            kcal100g REAL NOT NULL,
            protein100g REAL NOT NULL,
            fat100g REAL NOT NULL,
            carbs100g REAL NOT NULL,
            source TEXT NOT NULL,
            external_id TEXT NULL,
            provenance TEXT NOT NULL,
            updated_at TEXT NOT NULL
          );
          CREATE TABLE weight_entries (
            id TEXT NOT NULL PRIMARY KEY,
            measured_at_utc TEXT NOT NULL,
            local_day TEXT NOT NULL,
            kg REAL NOT NULL
          );
          CREATE TABLE water_entries (
            id TEXT NOT NULL PRIMARY KEY,
            consumed_at_utc TEXT NOT NULL,
            local_day TEXT NOT NULL,
            ml INTEGER NOT NULL
          );
          INSERT INTO settings (id, locale, theme, onboarding_done, kcal_goal)
          VALUES ('default', 'pl', 'dark', 1, 2150.0);
          INSERT INTO meals (id, title, category, eaten_at_utc, local_day, source, created_at, updated_at)
          VALUES ('m1', 'Legacy Meal', 'lunch', '2026-12-09T12:00:00.000Z', '2026-12-09', 'manual', '2026-12-09T12:00:00.000Z', '2026-12-09T12:00:00.000Z');
          INSERT INTO meal_items (id, meal_id, name, grams, kcal100g, protein100g, fat100g, carbs100g, nutrition_source, position)
          VALUES ('i1', 'm1', 'Chicken', 100, 165, 31, 3.57, 0, 'USDA', 0);
          PRAGMA user_version = 1;
        ''');
        raw.close();

        final migratedDb = AppDatabase(NativeDatabase(dbFile));
        final settings = await DriftSettingsRepository(migratedDb).load();
        expect(settings.localeCode, 'pl');
        expect(settings.theme, AppThemePreference.dark);
        expect(settings.onboardingDone, isTrue);
        expect(settings.kcalGoal, 2150.0);
        expect(settings.aiConsentGranted, isFalse);
        expect(settings.aiAttemptCount, 0);
        expect(settings.crashlyticsConsentGranted, isFalse);

        final meals = await DriftMealRepository(migratedDb)
            .getMealsForDay('2026-12-09');
        expect(meals.length, 1);
        expect(meals.single.title, 'Legacy Meal');

        final userVer = await migratedDb
            .customSelect('PRAGMA user_version;')
            .getSingle();
        expect(userVer.read<int>('user_version'), 3);

        final integrity = await migratedDb
            .customSelect('PRAGMA integrity_check;')
            .getSingle();
        expect(integrity.read<String>('integrity_check'), 'ok');

        await migratedDb.close();
      } finally {
        if (tempDir.existsSync()) {
          try {
            tempDir.deleteSync(recursive: true);
          } on FileSystemException {
            // Ignore transient Windows file lock during temp directory cleanup.
          }
        }
      }
    });

    test('migrates v2 SQLite database to v3 preserving existing data', () async {
      final tempDir = Directory.systemTemp.createTempSync('nv_mig_v2_');
      final dbFile = File('${tempDir.path}/legacy_v2.sqlite');
      try {
        final raw = raw_sqlite.sqlite3.open(dbFile.path);
        raw.execute('''
          CREATE TABLE settings (
            id TEXT NOT NULL PRIMARY KEY,
            locale TEXT NULL,
            theme TEXT NOT NULL DEFAULT 'system',
            onboarding_done INTEGER NOT NULL DEFAULT 0,
            kcal_goal REAL NULL,
            protein_goal_g REAL NULL,
            fat_goal_g REAL NULL,
            carbs_goal_g REAL NULL,
            water_goal_ml INTEGER NULL,
            ai_consent_granted INTEGER NOT NULL DEFAULT 0,
            ai_attempt_day TEXT NULL,
            ai_attempt_count INTEGER NOT NULL DEFAULT 0
          );
          CREATE TABLE meals (
            id TEXT NOT NULL PRIMARY KEY,
            title TEXT NOT NULL,
            category TEXT NOT NULL,
            eaten_at_utc TEXT NOT NULL,
            local_day TEXT NOT NULL,
            source TEXT NOT NULL,
            created_at TEXT NOT NULL,
            updated_at TEXT NOT NULL
          );
          CREATE TABLE meal_items (
            id TEXT NOT NULL PRIMARY KEY,
            meal_id TEXT NOT NULL REFERENCES meals(id) ON DELETE CASCADE,
            name TEXT NOT NULL,
            grams REAL NOT NULL,
            kcal100g REAL NOT NULL,
            protein100g REAL NOT NULL,
            fat100g REAL NOT NULL,
            carbs100g REAL NOT NULL,
            food_id TEXT NULL,
            nutrition_source TEXT NOT NULL,
            position INTEGER NOT NULL
          );
          CREATE TABLE foods (
            id TEXT NOT NULL PRIMARY KEY,
            name_pl TEXT NOT NULL,
            name_en TEXT NOT NULL,
            kcal100g REAL NOT NULL,
            protein100g REAL NOT NULL,
            fat100g REAL NOT NULL,
            carbs100g REAL NOT NULL,
            source TEXT NOT NULL,
            external_id TEXT NULL,
            provenance TEXT NOT NULL,
            updated_at TEXT NOT NULL
          );
          CREATE TABLE weight_entries (
            id TEXT NOT NULL PRIMARY KEY,
            measured_at_utc TEXT NOT NULL,
            local_day TEXT NOT NULL,
            kg REAL NOT NULL
          );
          CREATE TABLE water_entries (
            id TEXT NOT NULL PRIMARY KEY,
            consumed_at_utc TEXT NOT NULL,
            local_day TEXT NOT NULL,
            ml INTEGER NOT NULL
          );
          INSERT INTO settings (id, locale, theme, onboarding_done, kcal_goal, ai_consent_granted, ai_attempt_day, ai_attempt_count)
          VALUES ('default', 'en', 'light', 1, 2000.0, 1, '2026-12-10', 2);
          INSERT INTO weight_entries (id, measured_at_utc, local_day, kg)
          VALUES ('w-v2', '2026-12-10T08:00:00.000Z', '2026-12-10', 73.5);
          PRAGMA user_version = 2;
        ''');
        raw.close();

        final migratedDb = AppDatabase(NativeDatabase(dbFile));
        final settings = await DriftSettingsRepository(migratedDb).load();
        expect(settings.localeCode, 'en');
        expect(settings.theme, AppThemePreference.light);
        expect(settings.aiConsentGranted, isTrue);
        expect(settings.aiAttemptDay, '2026-12-10');
        expect(settings.aiAttemptCount, 2);
        expect(settings.crashlyticsConsentGranted, isFalse);

        final weights = await migratedDb
            .select(migratedDb.weightEntriesTable)
            .get();
        expect(weights.single.kg, 73.5);

        final userVer = await migratedDb
            .customSelect('PRAGMA user_version;')
            .getSingle();
        expect(userVer.read<int>('user_version'), 3);

        await migratedDb.close();
      } finally {
        if (tempDir.existsSync()) {
          try {
            tempDir.deleteSync(recursive: true);
          } on FileSystemException {
            // Ignore transient Windows file lock during temp directory cleanup.
          }
        }
      }
    });
  });
}
