import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/app.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/clock/app_clock.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/database/food_catalog_seeder.dart';
import 'package:nutrivision/features/meal/presentation/meal_editor_screen.dart';
import 'package:nutrivision/features/settings/data/drift_settings_repository.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';

final class _FixedClock implements AppClock {
  const _FixedClock(this._now);
  final DateTime _now;
  @override
  DateTime now() => _now;
}

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  testWidgets(
    'Offline manual meal flow: USDA + custom -> save -> restart -> diary -> edit -> delete',
    (tester) async {
      final tempDir = Directory.systemTemp.createTempSync('nutrivision_e2e_');
      final dbFile = File('${tempDir.path}/app.sqlite');
      final jsonStr = File('assets/foods/usda_core_v1.json').readAsStringSync();
      final fixedClock = _FixedClock(DateTime(2026, 12, 9, 13, 0));
      AppDatabase? db1;
      AppDatabase? db2;

      try {
        // First session: seed USDA, open app on Home with 500 kcal goal.
        db1 = AppDatabase(NativeDatabase(dbFile));
        await FoodCatalogSeeder(db1)
            .seedFromJsonString(jsonStr, nowUtc: fixedClock.now());
        await DriftSettingsRepository(db1).save(
          const AppSettings(
            localeCode: 'en',
            onboardingDone: true,
            kcalGoal: 500,
          ),
        );
        final initial1 = await DriftSettingsRepository(db1).load();

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appClockProvider.overrideWithValue(fixedClock),
              appDatabaseProvider.overrideWithValue(db1),
              initialAppSettingsProvider.overrideWithValue(initial1),
            ],
            child: const NutriVisionApp(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Goal: 500 kcal'), findsOneWidget);

        // Open Add -> Manual Entry.
        await tester.tap(find.byType(FloatingActionButton));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Manual Entry (Offline)'));
        await tester.pumpAndSettle();

        // Enter meal title and pick USDA Chicken breast (165 kcal/100g) * 200 g = 330 kcal.
        await tester.enterText(
          find.widgetWithText(TextField, 'Meal title'),
          'High Protein Lunch',
        );
        await tester.tap(find.text('Add from USDA catalog'));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField).last, 'chicken');
        await tester.pumpAndSettle();
        await tester.tap(find.text('Chicken breast, meat only, roasted'));
        await tester.pumpAndSettle();

        // Change grams from 100 to 200 in portion dialog.
        await tester.enterText(find.byType(TextFormField).last, '200');
        await tester.tap(find.text('Add ingredient'));
        await tester.pumpAndSettle();

        expect(find.text('330 kcal'), findsWidgets);

        // Add custom food: rejects incomplete fields first, then succeeds (300 kcal).
        await tester.tap(find.text('Add custom food (100 g)'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Add ingredient'));
        await tester.pumpAndSettle();
        expect(find.text('This field is required.'), findsWidgets);

        final customFields = find.byType(TextFormField);
        await tester.enterText(customFields.at(0), 'Olive Drizzle');
        await tester.enterText(customFields.at(1), '100');
        await tester.enterText(customFields.at(2), '300');
        await tester.enterText(customFields.at(3), '10');
        await tester.enterText(customFields.at(4), '5');
        await tester.enterText(customFields.at(5), '50');
        await tester.tap(find.text('Add ingredient'));
        await tester.pumpAndSettle();

        // Live meal total = 330 + 300 = 630 kcal.
        expect(find.text('630 kcal'), findsWidgets);

        final editorList = find.descendant(
          of: find.byType(MealEditorScreen),
          matching: find.byType(ListView),
        );
        final saveBtn = find.text('Save meal');
        await tester.drag(editorList, const Offset(0, -400));
        await tester.pumpAndSettle();
        await tester.tap(saveBtn);
        await tester.pumpAndSettle();

        // Dashboard reflects 630 kcal consumed and negative remaining (-130 kcal).
        expect(find.text('High Protein Lunch'), findsOneWidget);
        expect(find.text('Over goal: -130 kcal'), findsOneWidget);

        // Unmount and close DB to simulate cold restart.
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db1.close();
        db1 = null;

        // Second session: reopen same SQLite file.
        db2 = AppDatabase(NativeDatabase(dbFile));
        final initial2 = await DriftSettingsRepository(db2).load();

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appClockProvider.overrideWithValue(fixedClock),
              appDatabaseProvider.overrideWithValue(db2),
              initialAppSettingsProvider.overrideWithValue(initial2),
            ],
            child: const NutriVisionApp(),
          ),
        );
        await tester.pumpAndSettle();

        // Persisted after restart on Dashboard and Diary.
        expect(find.text('High Protein Lunch'), findsOneWidget);
        expect(find.text('Over goal: -130 kcal'), findsOneWidget);

        await tester.tap(find.text('Diary'));
        await tester.pumpAndSettle();
        expect(find.text('Lunch'), findsOneWidget);
        expect(find.text('High Protein Lunch'), findsOneWidget);

        // Open meal details -> edit custom item grams from 100 to 50 (150 kcal -> total 480 kcal).
        await tester.tap(find.text('High Protein Lunch'));
        await tester.pumpAndSettle();
        expect(find.text('Meal Details'), findsOneWidget);

        await tester.tap(find.widgetWithText(OutlinedButton, 'Edit'));
        await tester.pumpAndSettle();

        final editTooltips = find.byTooltip('Edit ingredient');
        await tester.drag(editorList, const Offset(0, -300));
        await tester.pumpAndSettle();
        await tester.tap(editTooltips.at(1));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextFormField).at(1), '50');
        await tester.tap(find.text('Update ingredient'));
        await tester.pumpAndSettle();

        expect(find.text('480 kcal'), findsWidgets);
        await tester.drag(editorList, const Offset(0, -400));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Save meal'));
        await tester.pumpAndSettle();

        expect(find.text('480 kcal'), findsWidgets);

        // Delete with confirmation.
        await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
        await tester.pumpAndSettle();
        expect(find.text('Delete meal?'), findsOneWidget);
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('Delete'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('No meals logged for this date.'), findsOneWidget);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db2.close();
        db2 = null;
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db1?.close();
        await db2?.close();
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      }
    },
  );
}
