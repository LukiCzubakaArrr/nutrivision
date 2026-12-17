import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/app.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/clock/app_clock.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/core/storage/temp_file_cleaner.dart';
import 'package:nutrivision/features/hydration/data/drift_hydration_repository.dart';
import 'package:nutrivision/features/hydration/domain/water_entry.dart';
import 'package:nutrivision/features/meal/data/drift_meal_repository.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/settings/data/drift_settings_repository.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';
import 'package:nutrivision/features/settings/presentation/settings_screen.dart';
import 'package:nutrivision/features/weight/data/drift_weight_repository.dart';
import 'package:nutrivision/features/weight/domain/weight_entry.dart';

final class _FixedClock implements AppClock {
  const _FixedClock(this._now);

  final DateTime _now;

  @override
  DateTime now() => _now;
}

final class _RecordingTempCleaner implements TempFileCleaner {
  int calls = 0;

  @override
  Future<void> clearTemporaryFiles() async {
    calls++;
  }
}

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  Widget buildApp({
    required AppDatabase db,
    required AppSettings settings,
    required DateTime fixedNow,
    TempFileCleaner? tempCleaner,
  }) {
    return ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        initialAppSettingsProvider.overrideWithValue(settings),
        appClockProvider.overrideWithValue(_FixedClock(fixedNow)),
        if (tempCleaner != null)
          tempFileCleanerProvider.overrideWithValue(tempCleaner),
      ],
      child: const NutriVisionApp(),
    );
  }

  testWidgets(
    'Hydration quick add, undo, custom entry, delete, and persistence across reopen',
    (tester) async {
      final fixedNow = DateTime(2026, 6, 10, 14, 30);
      final tempDir = Directory.systemTemp.createTempSync('nv_water_test_');
      final dbFile = File('${tempDir.path}/nutri.sqlite');
      const settings = AppSettings(
        localeCode: 'en',
        onboardingDone: true,
        kcalGoal: 2200,
        waterGoalMl: 2000,
      );

      var db = AppDatabase(NativeDatabase(dbFile));
      try {
        await DriftSettingsRepository(db).save(settings);

        await tester.pumpWidget(
          buildApp(db: db, settings: settings, fixedNow: fixedNow),
        );
        await tester.pumpAndSettle();

        // Quick +250 ml inline from Dashboard Water summary card (scroll clear of FAB).
        final homeScroll = find.byType(ListView).first;
        await tester.dragUntilVisible(
          find.text('+250 ml'),
          homeScroll,
          const Offset(0, -250),
        );
        await tester.drag(homeScroll, const Offset(0, -180));
        await tester.pumpAndSettle();
        await tester.tap(find.text('+250 ml'));
        await tester.pumpAndSettle();
        expect(find.text('250 / 2,000 ml'), findsOneWidget);

        // Navigate into Hydration screen by tapping card title.
        await tester.tap(find.text('Hydration'));
        await tester.pumpAndSettle();
        expect(find.text('250 / 2,000 ml'), findsOneWidget);

        // Quick +500 ml and Undo via snackbar.
        await tester.tap(find.text('+500 ml'));
        await tester.pumpAndSettle();
        expect(find.text('750 / 2,000 ml'), findsOneWidget);

        await tester.tap(find.text('Undo'));
        await tester.pumpAndSettle();
        expect(find.text('250 / 2,000 ml'), findsOneWidget);

        // Quick +150 ml then delete via entry delete button.
        await tester.tap(find.text('+150 ml'));
        await tester.pumpAndSettle();
        expect(find.text('400 / 2,000 ml'), findsOneWidget);
        ScaffoldMessenger.of(tester.element(find.byType(Scaffold).last))
            .hideCurrentSnackBar();
        await tester.pumpAndSettle();
        final waterScroll = find.byType(ListView).last;
        final delete150 = find.descendant(
          of: find.widgetWithText(ListTile, '150 ml'),
          matching: find.byTooltip('Delete water entry'),
        );
        await tester.dragUntilVisible(
          delete150,
          waterScroll,
          const Offset(0, -200),
        );
        await tester.drag(waterScroll, const Offset(0, -100));
        await tester.pumpAndSettle();
        await tester.tap(delete150);
        await tester.pumpAndSettle();
        await tester.dragUntilVisible(
          find.text('250 / 2,000 ml'),
          waterScroll,
          const Offset(0, 300),
        );
        await tester.pumpAndSettle();
        expect(find.text('250 / 2,000 ml'), findsOneWidget);

        // Invalid custom entry triggers validation error; valid 350 ml adds entry.
        await tester.enterText(find.byType(TextFormField), '0');
        await tester.tap(find.text('Add water'));
        await tester.pumpAndSettle();
        expect(find.text('Enter ml > 0 and <= 10000.'), findsOneWidget);

        await tester.enterText(find.byType(TextFormField), '350');
        await tester.tap(find.text('Add water'));
        await tester.pumpAndSettle();
        expect(find.text('600 / 2,000 ml'), findsOneWidget);

        // Unmount widgets before closing SQLite handle.
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();

        // Reopen SQLite file and verify entries survived restart.
        db = AppDatabase(NativeDatabase(dbFile));
        final persisted = await DriftHydrationRepository(db)
            .getEntriesForDay(LocalDay.fromDateTime(fixedNow));
        expect(persisted.map((e) => e.ml).toList()..sort(), [250, 350]);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      }
    },
  );

  testWidgets(
    'Weight add, edit, delete, LineChart trend, and persistence across reopen',
    (tester) async {
      final fixedNow = DateTime(2026, 6, 10, 9, 0);
      final yesterday = DateTime(2026, 6, 9, 9, 0);
      final tempDir = Directory.systemTemp.createTempSync('nv_weight_test_');
      final dbFile = File('${tempDir.path}/nutri.sqlite');
      const settings = AppSettings(localeCode: 'en', onboardingDone: true);

      var db = AppDatabase(NativeDatabase(dbFile));
      try {
        await DriftSettingsRepository(db).save(settings);
        await DriftWeightRepository(db).saveEntry(
          WeightEntry(
            id: 'seed-yesterday',
            measuredAtUtc: yesterday.toUtc(),
            localDay: LocalDay.fromDateTime(yesterday),
            kg: 76.2,
          ),
        );

        await tester.pumpWidget(
          buildApp(db: db, settings: settings, fixedNow: fixedNow),
        );
        await tester.pumpAndSettle();

        // Navigate via Settings -> Tracking -> Body Weight.
        await tester.tap(find.text('Settings'));
        await tester.pumpAndSettle();
        final settingsScroll = find.descendant(
          of: find.byType(SettingsScreen),
          matching: find.byType(ListView),
        );
        await tester.dragUntilVisible(
          find.text('Body Weight'),
          settingsScroll,
          const Offset(0, -250),
        );
        await tester.tap(find.text('Body Weight'));
        await tester.pumpAndSettle();

        expect(find.text('76.2 kg'), findsOneWidget);

        // Add invalid weight then valid 75.5 kg for today.
        await tester.tap(find.byType(FloatingActionButton));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextFormField), '0');
        await tester.tap(find.text('Save weight'));
        await tester.pumpAndSettle();
        expect(find.text('Enter weight > 0 and <= 500 kg.'), findsOneWidget);

        await tester.enterText(find.byType(TextFormField), '75.5');
        await tester.tap(find.text('Save weight'));
        await tester.pumpAndSettle();

        // Two distinct days -> LineChart renders and Latest shows 75.5 kg.
        expect(find.byType(LineChart), findsOneWidget);
        expect(find.text('Latest: 75.5 kg'), findsOneWidget);

        // Edit today's measurement (first item in descending list) to 74.9 kg.
        await tester.tap(find.byTooltip('Edit').first);
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextFormField), '74.9');
        await tester.tap(find.text('Save weight'));
        await tester.pumpAndSettle();
        expect(find.text('Latest: 74.9 kg'), findsOneWidget);

        // Delete yesterday's measurement with confirmation.
        await tester.tap(find.byTooltip('Delete').last);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Delete'));
        await tester.pumpAndSettle();
        expect(find.text('76.2 kg'), findsNothing);
        expect(find.text('74.9 kg'), findsOneWidget);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();

        db = AppDatabase(NativeDatabase(dbFile));
        final persisted = await DriftWeightRepository(db).getEntriesForDays([
          LocalDay.fromDateTime(yesterday),
          LocalDay.fromDateTime(fixedNow),
        ]);
        expect(persisted.length, 1);
        expect(persisted.single.kg, 74.9);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      }
    },
  );

  testWidgets(
    'Statistics 7/30-day window toggle renders charts and entry-day averages',
    (tester) async {
      final fixedNow = DateTime(2026, 6, 10, 12, 0);
      final recentDay = LocalDay.fromDateTime(DateTime(2026, 6, 9, 12, 0));
      final olderDay = LocalDay.fromDateTime(DateTime(2026, 5, 25, 12, 0));
      final db = AppDatabase(NativeDatabase.memory());

      try {
        const settings = AppSettings(localeCode: 'en', onboardingDone: true);
        await DriftSettingsRepository(db).save(settings);

        final mealRepo = DriftMealRepository(db);
        await mealRepo.saveMeal(
          MealRecord(
            id: 'm-recent',
            title: 'Recent Meal',
            category: MealCategory.lunch,
            eatenAtUtc: DateTime.utc(2026, 6, 9, 12),
            localDay: recentDay,
            source: MealSource.manual,
            createdAtUtc: DateTime.utc(2026, 6, 9, 12),
            updatedAtUtc: DateTime.utc(2026, 6, 9, 12),
            items: const [
              MealItem(
                id: 'i-recent',
                mealId: 'm-recent',
                name: 'Chicken',
                grams: 100,
                kcal100g: 1600,
                protein100g: 100,
                fat100g: 40,
                carbs100g: 180,
                nutritionSource: 'manual',
                position: 0,
              ),
            ],
          ),
        );
        await mealRepo.saveMeal(
          MealRecord(
            id: 'm-older',
            title: 'Older Meal',
            category: MealCategory.dinner,
            eatenAtUtc: DateTime.utc(2026, 5, 25, 18),
            localDay: olderDay,
            source: MealSource.manual,
            createdAtUtc: DateTime.utc(2026, 5, 25, 18),
            updatedAtUtc: DateTime.utc(2026, 5, 25, 18),
            items: const [
              MealItem(
                id: 'i-older',
                mealId: 'm-older',
                name: 'Oats',
                grams: 100,
                kcal100g: 2000,
                protein100g: 80,
                fat100g: 50,
                carbs100g: 260,
                nutritionSource: 'manual',
                position: 0,
              ),
            ],
          ),
        );

        await DriftHydrationRepository(db).addEntry(
          WaterEntry(
            id: 'water-1',
            consumedAtUtc: DateTime.utc(2026, 6, 9, 15),
            localDay: recentDay,
            ml: 1500,
          ),
        );
        await DriftWeightRepository(db).saveEntry(
          WeightEntry(
            id: 'wt-1',
            measuredAtUtc: DateTime.utc(2026, 6, 9, 8),
            localDay: recentDay,
            kg: 72.4,
          ),
        );
        await DriftWeightRepository(db).saveEntry(
          WeightEntry(
            id: 'wt-2',
            measuredAtUtc: DateTime.utc(2026, 5, 25, 8),
            localDay: olderDay,
            kg: 73.6,
          ),
        );

        await tester.pumpWidget(
          buildApp(db: db, settings: settings, fixedNow: fixedNow),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Stats'));
        await tester.pumpAndSettle();

        // In 7-day window only m-recent (1,600 kcal) is included.
        expect(find.text('1 of 7 days with meals'), findsOneWidget);
        expect(find.text('Avg kcal: 1,600 kcal'), findsOneWidget);
        expect(find.byType(BarChart), findsNWidgets(2));

        // Switch to 30-day window -> includes m-older as well ((1600+2000)/2 = 1800) and LineChart.
        await tester.tap(find.text('30 days'));
        await tester.pumpAndSettle();

        expect(find.text('2 of 30 days with meals'), findsOneWidget);
        expect(find.text('Avg kcal: 1,800 kcal'), findsOneWidget);
        expect(find.byType(LineChart), findsOneWidget);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();
      }
    },
  );

  testWidgets(
    'Settings full local data reset wipes SQLite tables, clears temp files, and opens Onboarding',
    (tester) async {
      final fixedNow = DateTime(2026, 6, 10, 12, 0);
      final today = LocalDay.fromDateTime(fixedNow);
      final db = AppDatabase(NativeDatabase.memory());
      final tempCleaner = _RecordingTempCleaner();

      try {
        const settings = AppSettings(
          localeCode: 'en',
          onboardingDone: true,
          kcalGoal: 2200,
        );
        await DriftSettingsRepository(db).save(settings);
        await DriftHydrationRepository(db).addEntry(
          WaterEntry(
            id: 'w-reset',
            consumedAtUtc: fixedNow.toUtc(),
            localDay: today,
            ml: 300,
          ),
        );
        await DriftWeightRepository(db).saveEntry(
          WeightEntry(
            id: 'wt-reset',
            measuredAtUtc: fixedNow.toUtc(),
            localDay: today,
            kg: 74.0,
          ),
        );
        await DriftMealRepository(db).saveMeal(
          MealRecord(
            id: 'm-reset',
            title: 'Reset Meal',
            category: MealCategory.breakfast,
            eatenAtUtc: fixedNow.toUtc(),
            localDay: today,
            source: MealSource.manual,
            createdAtUtc: fixedNow.toUtc(),
            updatedAtUtc: fixedNow.toUtc(),
            items: const [
              MealItem(
                id: 'i-reset',
                mealId: 'm-reset',
                name: 'Egg',
                grams: 100,
                kcal100g: 155,
                protein100g: 13,
                fat100g: 11,
                carbs100g: 1.1,
                nutritionSource: 'manual',
                position: 0,
              ),
            ],
          ),
        );

        await tester.pumpWidget(
          buildApp(
            db: db,
            settings: settings,
            fixedNow: fixedNow,
            tempCleaner: tempCleaner,
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Settings'));
        await tester.pumpAndSettle();

        final settingsScroll = find.descendant(
          of: find.byType(SettingsScreen),
          matching: find.byType(ListView),
        );
        await tester.dragUntilVisible(
          find.text('Delete all local data'),
          settingsScroll,
          const Offset(0, -300),
        );
        await tester.tap(find.text('Delete all local data'));
        await tester.pumpAndSettle();

        expect(find.text('Delete all local data?'), findsOneWidget);
        await tester.tap(find.text('Delete everything'));
        await tester.pumpAndSettle();

        // Redirected back to Onboarding and temp cleaner invoked.
        expect(find.text('Welcome to NutriVision AI'), findsOneWidget);
        expect(tempCleaner.calls, 1);

        expect(await DriftMealRepository(db).getMealsForDays([today]), isEmpty);
        expect(
          await DriftHydrationRepository(db).getEntriesForDay(today),
          isEmpty,
        );
        expect(
          await DriftWeightRepository(db).getEntriesForDays([today]),
          isEmpty,
        );
        final resetSettings = await DriftSettingsRepository(db).load();
        expect(resetSettings.onboardingDone, isFalse);
        expect(resetSettings.kcalGoal, isNull);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();
      }
    },
  );
}
