import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/app.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/features/settings/data/drift_settings_repository.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Widget buildTestApp({AppSettings initialSettings = const AppSettings()}) {
    return ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        initialAppSettingsProvider.overrideWithValue(initialSettings),
      ],
      child: const NutriVisionApp(),
    );
  }

  testWidgets('Onboarding saves validated goals to Drift and opens Home', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildTestApp(initialSettings: const AppSettings(localeCode: 'en')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome to NutriVision AI'), findsOneWidget);
    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Invalid negative goal shows validation error.
    await tester.enterText(find.byType(TextFormField).first, '-200');
    await tester.ensureVisible(find.text('Save & Start'));
    await tester.tap(find.text('Save & Start'));
    await tester.pumpAndSettle();
    expect(
      find.text('Enter a positive number or leave blank.'),
      findsOneWidget,
    );

    // Valid goal saves to Drift and navigates to Home.
    await tester.enterText(find.byType(TextFormField).first, '2100');
    await tester.tap(find.text('Save & Start'));
    await tester.pumpAndSettle();

    expect(find.text('Goal: 2,100 kcal'), findsOneWidget);
    expect(find.text('Remaining: 2,100 kcal'), findsOneWidget);
    final persisted = await DriftSettingsRepository(db).load();
    expect(persisted.onboardingDone, isTrue);
    expect(persisted.kcalGoal, 2100);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });

  testWidgets('Onboarding opens Demo Mode and exits to Home shell', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildTestApp(initialSettings: const AppSettings(localeCode: 'en')),
    );
    await tester.pumpAndSettle();

    expect(find.text('DEMO MODE • OFFLINE SAMPLE'), findsOneWidget);

    await tester.ensureVisible(find.text('Try Demo Mode'));
    await tester.tap(find.text('Try Demo Mode'));
    await tester.pumpAndSettle();

    expect(find.text('Chicken with Rice & Broccoli'), findsWidgets);
    await tester.drag(find.byType(ListView).last, const Offset(0, -350));
    await tester.pumpAndSettle();
    expect(
      find.text('This is an estimate. Review ingredients and portions.'),
      findsOneWidget,
    );

    final exitButton = find.text('Exit Demo Mode');
    await tester.drag(find.byType(ListView).last, const Offset(0, -1200));
    await tester.pumpAndSettle();
    await tester.tap(exitButton);
    await tester.pumpAndSettle();

    expect(find.text('Today'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });

  testWidgets('Switches language PL/EN and ThemeMode live in Settings', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildTestApp(initialSettings: const AppSettings(localeCode: 'en')),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Skip to Home'));
    await tester.tap(find.text('Skip to Home'));
    await tester.pumpAndSettle();

    // Navigate to Add Meal via centered '+' FAB and back.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Manual Entry (Offline)'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Navigate through bottom tabs.
    await tester.tap(find.text('Diary'));
    await tester.pumpAndSettle();
    expect(find.text('No meals logged for this date.'), findsOneWidget);

    await tester.tap(find.text('Stats'));
    await tester.pumpAndSettle();
    expect(find.text('Statistics'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);

    // Switch language to Polish without restarting.
    await tester.tap(find.text('Polski'));
    await tester.pumpAndSettle();
    expect(find.text('Ustawienia'), findsWidgets);
    expect(find.text('Wygląd'), findsOneWidget);

    // Switch theme to Dark.
    await tester.tap(find.text('Ciemny'));
    await tester.pumpAndSettle();
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.dark);

    final persisted = await DriftSettingsRepository(db).load();
    expect(persisted.localeCode, 'pl');
    expect(persisted.theme, AppThemePreference.dark);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });

  testWidgets(
    'Supports 200% text scaling on Onboarding and Demo without overflow',
    (tester) async {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(2.0)),
          child: buildTestApp(
            initialSettings: const AppSettings(localeCode: 'pl'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Witaj w NutriVision AI'), findsOneWidget);
      final startDemo = find.text('Wypróbuj tryb demo');
      await tester.ensureVisible(startDemo);
      await tester.tap(startDemo);
      await tester.pumpAndSettle();

      expect(find.text('Kurczak z ryżem i brokułami'), findsWidgets);
      expect(tester.takeException(), isNull);
    },
  );
}
