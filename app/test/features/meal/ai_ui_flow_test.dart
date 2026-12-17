import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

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
import 'package:nutrivision/features/meal/domain/ai_meal_contract.dart';
import 'package:nutrivision/features/meal/domain/ai_remote_config.dart';
import 'package:nutrivision/features/meal/domain/image_processor.dart';
import 'package:nutrivision/features/meal/domain/meal_analyzer.dart';
import 'package:nutrivision/features/meal/domain/media_capture.dart';
import 'package:nutrivision/features/meal/presentation/meal_editor_screen.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';

final Uint8List _syntheticPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=',
);

final class _FixedClock implements AppClock {
  const _FixedClock(this._now);
  final DateTime _now;
  @override
  DateTime now() => _now;
}

final class _FakeGallery implements GalleryPickerService {
  @override
  Future<Uint8List?> pickImageBytes() async => _syntheticPng;
}

final class _FakeProcessor implements ImageProcessor {
  @override
  Future<ProcessedMealImage> processBytes(
    Uint8List rawBytes, {
    int maxSide = ImageMimeValidator.defaultMaxSide,
    int targetBytes = ImageMimeValidator.defaultTargetBytes,
    int maxBytes = ImageMimeValidator.defaultMaxBytes,
  }) async {
    return ProcessedMealImage(
      bytes: rawBytes,
      mimeType: 'image/png',
      width: 640,
      height: 480,
    );
  }
}

final class _FakeRemoteConfig implements RemoteConfigService {
  @override
  AiRemoteConfig get currentConfig => const AiRemoteConfig(
    aiEnabled: true,
    aiModel: 'gemini-2.5-flash-lite',
    dailyLocalLimit: 5,
  );

  @override
  Future<void> refreshInBackground() async {}
}

final class _QueuedMealAnalyzer implements MealAnalyzer {
  _QueuedMealAnalyzer(this._responses);
  final List<AiMealContractResponse> _responses;
  int calls = 0;

  @override
  Future<AiMealContractResponse> analyzeMealImage(
    ProcessedMealImage image, {
    required AiRemoteConfig config,
  }) async {
    calls++;
    return _responses.removeAt(0);
  }
}

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  testWidgets(
    'AI consent -> no_food -> valid result -> resolve incomplete item -> save as AI meal',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      final jsonStr = File('assets/foods/usda_core_v1.json').readAsStringSync();
      await FoodCatalogSeeder(db)
          .seedFromJsonString(jsonStr, nowUtc: DateTime.utc(2026, 12, 9));

      final analyzer = _QueuedMealAnalyzer([
        const AiMealContractResponse(
          schemaVersion: 1,
          status: AiContractStatus.noFood,
          mealName: null,
          ingredients: [],
          warnings: [],
        ),
        const AiMealContractResponse(
          schemaVersion: 1,
          status: AiContractStatus.ok,
          mealName: 'AI Chicken Bowl',
          ingredients: [
            AiContractIngredient(
              namePl: 'Pierś z kurczaka pieczona',
              searchEn: 'Chicken breast',
              grams: 150,
              uncertainty: AiUncertainty.medium,
            ),
            AiContractIngredient(
              namePl: 'Tajemniczy dodatek',
              searchEn: 'mystery topping',
              grams: null,
              uncertainty: AiUncertainty.high,
            ),
          ],
          warnings: ['Check sauce calories.'],
        ),
      ]);

      try {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appClockProvider.overrideWithValue(
                _FixedClock(DateTime(2026, 12, 9, 14, 0)),
              ),
              appDatabaseProvider.overrideWithValue(db),
              initialAppSettingsProvider.overrideWithValue(
                const AppSettings(localeCode: 'en', onboardingDone: true),
              ),
              galleryPickerServiceProvider.overrideWithValue(_FakeGallery()),
              imageProcessorProvider.overrideWithValue(_FakeProcessor()),
              remoteConfigServiceProvider.overrideWithValue(
                _FakeRemoteConfig(),
              ),
              mealAnalyzerProvider.overrideWithValue(analyzer),
            ],
            child: const NutriVisionApp(),
          ),
        );
        await tester.pumpAndSettle();

        // Open Gallery -> Preview.
        await tester.tap(find.byType(FloatingActionButton));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Choose from Gallery'));
        await tester.pumpAndSettle();

        expect(
          find.text('Daily local AI attempts left: 5 / 5'),
          findsOneWidget,
        );

        // Decline consent first: analyzer must not be called.
        await tester.tap(find.text('Analyze with AI'));
        await tester.pumpAndSettle();
        expect(find.text('Send photo for AI estimation?'), findsOneWidget);
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('Cancel'),
          ),
        );
        await tester.pumpAndSettle();
        expect(analyzer.calls, 0);

        // Accept consent: 1st call returns no_food.
        await tester.tap(find.text('Analyze with AI'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('I understand, analyze'));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'No food was detected in this photo. Retake the photo or log manually.',
          ),
          findsOneWidget,
        );
        expect(
          find.text('Daily local AI attempts left: 4 / 5'),
          findsOneWidget,
        );

        // 2nd call skips dialog (consent persisted) and opens Review with 1 incomplete item.
        await tester.drag(find.byType(ListView).last, const Offset(0, -150));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Analyze with AI'));
        await tester.pumpAndSettle();

        expect(find.text('New Meal'), findsOneWidget);
        expect(find.text('• Check sauce calories.'), findsOneWidget);

        final editorList = find.descendant(
          of: find.byType(MealEditorScreen),
          matching: find.byType(ListView),
        );
        await tester.dragUntilVisible(
          find.text('Portion weight missing — tap Edit to enter grams.'),
          editorList,
          const Offset(0, -300),
        );
        await tester.pumpAndSettle();
        expect(
          find.text('Portion weight missing — tap Edit to enter grams.'),
          findsOneWidget,
        );

        await tester.dragUntilVisible(
          find.text('Save meal'),
          editorList,
          const Offset(0, -300),
        );
        await tester.pumpAndSettle();

        // Saving while incomplete is blocked.
        await tester.tap(find.text('Save meal'));
        await tester.pumpAndSettle();
        expect(
          find.text(
            'Complete missing portion weights or USDA matches before saving.',
          ),
          findsOneWidget,
        );

        // Pick USDA match for the 2nd item, then save.
        await tester.dragUntilVisible(
          find.text('Pick USDA match'),
          editorList,
          const Offset(0, 200),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Pick USDA match'));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField).last, 'broccoli');
        await tester.pumpAndSettle();
        await tester.tap(find.text('Broccoli, cooked, boiled, drained'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Add ingredient'));
        await tester.pumpAndSettle();

        await tester.dragUntilVisible(
          find.text('Save meal'),
          editorList,
          const Offset(0, -300),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Save meal'));
        await tester.pumpAndSettle();

        expect(find.text('AI Chicken Bowl'), findsOneWidget);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();
      }
    },
  );
}
