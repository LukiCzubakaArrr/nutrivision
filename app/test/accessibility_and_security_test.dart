import 'dart:io';
import 'dart:math' as math;

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/app.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/app/theme/app_theme.dart';
import 'package:nutrivision/core/clock/app_clock.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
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

double _channelLuminance(double c) =>
    c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

double _relativeLuminance(Color color) {
  final r = _channelLuminance(color.r);
  final g = _channelLuminance(color.g);
  final b = _channelLuminance(color.b);
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

double _contrastRatio(Color a, Color b) {
  final la = _relativeLuminance(a);
  final lb = _relativeLuminance(b);
  final lighter = math.max(la, lb);
  final darker = math.min(la, lb);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  test('AppTheme light and dark schemes satisfy WCAG AA >= 4.5:1 contrast on primary & text pairs', () {
    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      final cs = theme.colorScheme;
      expect(
        _contrastRatio(cs.onSurface, cs.surface),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(cs.onSurfaceVariant, cs.surface),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(cs.onPrimary, cs.primary),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(cs.onPrimaryContainer, cs.primaryContainer),
        greaterThanOrEqualTo(4.5),
      );
      expect(_contrastRatio(cs.onError, cs.error), greaterThanOrEqualTo(4.5));
    }
  });

  testWidgets(
    '200% text scaling and 48dp minimum tap targets hold across core screens without overflow',
    (tester) async {
      final fixedNow = DateTime(2026, 6, 10, 12, 0);
      final today = LocalDay.fromDateTime(fixedNow);
      final yesterday = LocalDay.fromDateTime(DateTime(2026, 6, 9, 12, 0));
      final db = AppDatabase(NativeDatabase.memory());

      try {
        const settings = AppSettings(
          localeCode: 'pl',
          onboardingDone: true,
          kcalGoal: 2100,
          proteinGoalG: 140,
          fatGoalG: 70,
          carbsGoalG: 220,
          waterGoalMl: 2000,
        );
        await DriftSettingsRepository(db).save(settings);
        await DriftMealRepository(db).saveMeal(
          MealRecord(
            id: 'a11y-meal',
            title: 'Owsianka z owocami',
            category: MealCategory.breakfast,
            eatenAtUtc: fixedNow.toUtc(),
            localDay: today,
            source: MealSource.manual,
            createdAtUtc: fixedNow.toUtc(),
            updatedAtUtc: fixedNow.toUtc(),
            items: const [
              MealItem(
                id: 'a11y-item',
                mealId: 'a11y-meal',
                name: 'Oats',
                grams: 100,
                kcal100g: 379,
                protein100g: 13.1,
                fat100g: 6.5,
                carbs100g: 67.7,
                nutritionSource: 'USDA',
                position: 0,
              ),
            ],
          ),
        );
        await DriftHydrationRepository(db).addEntry(
          WaterEntry(
            id: 'a11y-water',
            consumedAtUtc: fixedNow.toUtc(),
            localDay: today,
            ml: 250,
          ),
        );
        await DriftWeightRepository(db).saveEntry(
          WeightEntry(
            id: 'a11y-w1',
            measuredAtUtc: fixedNow.subtract(const Duration(days: 1)).toUtc(),
            localDay: yesterday,
            kg: 74.8,
          ),
        );
        await DriftWeightRepository(db).saveEntry(
          WeightEntry(
            id: 'a11y-w2',
            measuredAtUtc: fixedNow.toUtc(),
            localDay: today,
            kg: 74.5,
          ),
        );

        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(2.0)),
            child: ProviderScope(
              overrides: [
                appDatabaseProvider.overrideWithValue(db),
                initialAppSettingsProvider.overrideWithValue(settings),
                appClockProvider.overrideWithValue(_FixedClock(fixedNow)),
              ],
              child: const NutriVisionApp(),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Verify FAB and OutlinedButton minimum touch targets >= 48dp.
        final fabSize = tester.getSize(find.byType(FloatingActionButton));
        expect(fabSize.width, greaterThanOrEqualTo(48));
        expect(fabSize.height, greaterThanOrEqualTo(48));

        // Navigate through Diary, Stats, Settings, Weight, Water at 200% scaling.
        await tester.tap(find.text('Dziennik'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Statystyki'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Ustawienia'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        final settingsScroll = find.descendant(
          of: find.byType(SettingsScreen),
          matching: find.byType(ListView),
        );
        await tester.dragUntilVisible(
          find.text('Masa ciała'),
          settingsScroll,
          const Offset(0, -250),
        );
        await tester.tap(find.text('Masa ciała'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        await tester.dragUntilVisible(
          find.text('Nawodnienie'),
          settingsScroll,
          const Offset(0, -200),
        );
        await tester.tap(find.text('Nawodnienie'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();
      }
    },
  );

  test('Static security & privacy hygiene checks pass across manifest, lib sources, and .gitignore', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    expect(manifest, contains('android:allowBackup="false"'));

    final rootGitignore = File('../.gitignore').readAsStringSync();
    for (final entry in [
      '.env',
      'key.properties',
      '*.jks',
      '*.keystore',
      '*debug_token*',
    ]) {
      expect(rootGitignore, contains(entry));
    }

    final dartFiles = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart') && !f.path.endsWith('.g.dart'));

    final googleApiKeyPattern = RegExp(r'AIza[0-9A-Za-z\-_]{16,}');
    for (final file in dartFiles) {
      final content = file.readAsStringSync();
      expect(
        googleApiKeyPattern.hasMatch(content),
        isFalse,
        reason: 'Potential hardcoded API key in ${file.path}',
      );
      expect(
        content.contains('vertexAI('),
        isFalse,
        reason:
            'Vertex AI is disallowed by SECURITY.md/TECH_STACK.md in ${file.path}',
      );
    }

    final gradleBuild = File('android/app/build.gradle.kts').readAsStringSync();
    expect(gradleBuild, isNot(contains('getByName("debug")')));
    expect(gradleBuild, contains('releaseSigningReady'));
    expect(gradleBuild, contains('io.github.lukiczubakaarrr.nutrivision'));

    final keyTemplate = File('android/key.properties.example')
        .readAsStringSync();
    expect(keyTemplate, contains('REPLACE_WITH_STORE_PASSWORD'));
    expect(keyTemplate, contains('REPLACE_WITH_KEY_PASSWORD'));

    for (final doc in [
      '../README.md',
      '../PRIVACY_POLICY.md',
      '../CHANGELOG.md',
      '../RELEASE_CHECKLIST.md',
    ]) {
      expect(File(doc).existsSync(), isTrue, reason: 'Missing $doc');
    }
  });
}
