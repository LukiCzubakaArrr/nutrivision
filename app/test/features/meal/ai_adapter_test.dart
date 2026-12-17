import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nutrivision/core/clock/app_clock.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/database/food_catalog_seeder.dart';
import 'package:nutrivision/core/errors/app_failure.dart';
import 'package:nutrivision/features/meal/data/drift_meal_repository.dart';
import 'package:nutrivision/features/meal/data/firebase_meal_analyzer.dart';
import 'package:nutrivision/features/meal/data/firebase_remote_config_service.dart';
import 'package:nutrivision/features/meal/domain/ai_analysis_coordinator.dart';
import 'package:nutrivision/features/meal/domain/ai_meal_contract.dart';
import 'package:nutrivision/features/meal/domain/ai_remote_config.dart';
import 'package:nutrivision/features/meal/domain/image_processor.dart';
import 'package:nutrivision/features/meal/domain/meal_analyzer.dart';
import 'package:nutrivision/features/meal/domain/usda_catalog_matcher.dart';

class _MockRemoteConfig extends Mock implements FirebaseRemoteConfig {}

final class _FixedClock implements AppClock {
  _FixedClock(this.current);
  DateTime current;
  @override
  DateTime now() => current;
}

ProcessedMealImage _sampleJpeg({int bytes = 100}) => ProcessedMealImage(
  bytes: Uint8List.fromList([0xFF, 0xD8, 0xFF, ...List.filled(bytes, 1)]),
  mimeType: 'image/jpeg',
  width: 768,
  height: 512,
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 1),
        minimumFetchInterval: Duration.zero,
      ),
    );
  });

  group('AiMealContractParser', () {
    test('parses valid v1 ok response including null grams', () {
      const raw = '''
      {
        "schema_version": 1,
        "status": "ok",
        "meal_name": "Ryż z kurczakiem",
        "ingredients": [
          {"name_pl": "Ryż gotowany", "search_en": "rice cooked", "grams": 150, "uncertainty": "high"},
          {"name_pl": "Pierś kurczaka", "search_en": "chicken breast", "grams": null, "uncertainty": "medium"}
        ],
        "warnings": ["Nie można ocenić ilości oleju."]
      }
      ''';
      final parsed = AiMealContractParser.parse(raw);
      expect(parsed.status, AiContractStatus.ok);
      expect(parsed.mealName, 'Ryż z kurczakiem');
      expect(parsed.ingredients.length, 2);
      expect(parsed.ingredients.first.grams, 150);
      expect(parsed.ingredients.last.grams, isNull);
      expect(parsed.warnings, ['Nie można ocenić ilości oleju.']);
    });

    test('treats no_food with empty ingredients as valid outcome', () {
      const raw =
          '{"schema_version":1,"status":"no_food","meal_name":null,"ingredients":[],"warnings":[]}';
      final parsed = AiMealContractParser.parse(raw);
      expect(parsed.status, AiContractStatus.noFood);
      expect(parsed.ingredients, isEmpty);
    });

    test('rejects invalid JSON, bad enums, oversized grams, and >15 items', () {
      expect(
        () => AiMealContractParser.parse('{bad json'),
        throwsA(
          isA<AiAnalysisException>().having(
            (e) => e.failure.type,
            'type',
            AppFailureType.invalidResponse,
          ),
        ),
      );
      expect(
        () => AiMealContractParser.parse(
          '{"schema_version":1,"status":"maybe","meal_name":"X","ingredients":[]}',
        ),
        throwsA(isA<AiAnalysisException>()),
      );
      expect(
        () => AiMealContractParser.parse(
          '{"schema_version":1,"status":"ok","meal_name":"X","ingredients":[{"name_pl":"A","search_en":"a","grams":5001,"uncertainty":"low"}]}',
        ),
        throwsA(isA<AiAnalysisException>()),
      );
      expect(
        () => AiMealContractParser.parse(
          '{"schema_version":1,"status":"ok","meal_name":"X","ingredients":[{"name_pl":"A","search_en":"a","grams":100,"uncertainty":"extreme"}]}',
        ),
        throwsA(isA<AiAnalysisException>()),
      );
      final sixteen = List.generate(
        16,
        (i) =>
            '{"name_pl":"Food $i","search_en":"food $i","grams":10,"uncertainty":"low"}',
      ).join(',');
      expect(
        () => AiMealContractParser.parse(
          '{"schema_version":1,"status":"ok","meal_name":"X","ingredients":[$sixteen]}',
        ),
        throwsA(isA<AiAnalysisException>()),
      );
    });
  });

  group('AiRemoteConfig & FirebaseRemoteConfigService', () {
    test('defaults to disabled and clamps unsafe/out-of-range values', () {
      const defaults = AiRemoteConfig();
      expect(defaults.aiEnabled, isFalse);
      expect(defaults.isLiveReady, isFalse);
      expect(defaults.dailyLocalLimit, 5);

      final unsafeModel = AiRemoteConfig.fromRaw(
        aiEnabled: true,
        aiModel: 'https://evil.example/endpoint',
        dailyLocalLimit: 999,
        imageMaxSide: 50,
        maxOutputTokens: 99999,
      );
      expect(unsafeModel.isLiveReady, isFalse);
      expect(unsafeModel.dailyLocalLimit, 20);
      expect(unsafeModel.imageMaxSide, 256);
      expect(unsafeModel.maxOutputTokens, 2048);
    });

    test('keeps last valid Remote Config when fetch fails', () async {
      final rc = _MockRemoteConfig();
      when(() => rc.setConfigSettings(any())).thenAnswer((_) async {});
      when(() => rc.setDefaults(any())).thenAnswer((_) async {});
      when(() => rc.fetchAndActivate()).thenAnswer((_) async => true);
      when(() => rc.getBool('ai_enabled')).thenReturn(true);
      when(() => rc.getString('ai_model')).thenReturn('gemini-2.5-flash-lite');
      when(() => rc.getInt('daily_local_limit')).thenReturn(5);
      when(() => rc.getInt('image_max_side')).thenReturn(768);
      when(() => rc.getInt('max_output_tokens')).thenReturn(1024);

      final service = FirebaseRemoteConfigService(
        firebaseReady: true,
        remoteConfig: rc,
      );
      await service.refreshInBackground();
      expect(service.currentConfig.isLiveReady, isTrue);
      expect(service.currentConfig.aiModel, 'gemini-2.5-flash-lite');

      // Subsequent network error preserves previous valid config.
      when(() => rc.fetchAndActivate()).thenThrow(Exception('network down'));
      await service.refreshInBackground();
      expect(service.currentConfig.isLiveReady, isTrue);
    });
  });

  group('FirebaseMealAnalyzer', () {
    const liveConfig = AiRemoteConfig(
      aiEnabled: true,
      aiModel: 'gemini-2.5-flash-lite',
    );

    test(
      'rejects unconfigured Firebase, kill switch, bad MIME, and >2MB payload',
      () async {
        final unconfigured = FirebaseMealAnalyzer(firebaseReady: false);
        await expectLater(
          () =>
              unconfigured.analyzeMealImage(_sampleJpeg(), config: liveConfig),
          throwsA(
            isA<AiAnalysisException>().having(
              (e) => e.failure.type,
              'type',
              AppFailureType.unavailable,
            ),
          ),
        );

        final analyzer = FirebaseMealAnalyzer(
          firebaseReady: true,
          invoker: ({
            required model,
            required systemInstruction,
            required generationConfig,
            required contents,
          }) async => '{}',
        );

        await expectLater(
          () => analyzer.analyzeMealImage(
            _sampleJpeg(),
            config: const AiRemoteConfig(aiEnabled: false),
          ),
          throwsA(
            isA<AiAnalysisException>().having(
              (e) => e.failure.type,
              'type',
              AppFailureType.unavailable,
            ),
          ),
        );

        final badMime = ProcessedMealImage(
          bytes: Uint8List.fromList([1, 2, 3, 4]),
          mimeType: 'image/webp',
          width: 100,
          height: 100,
        );
        await expectLater(
          () => analyzer.analyzeMealImage(badMime, config: liveConfig),
          throwsA(
            isA<AiAnalysisException>().having(
              (e) => e.failure.type,
              'type',
              AppFailureType.invalidInput,
            ),
          ),
        );

        final oversized = _sampleJpeg(bytes: 2 * 1024 * 1024 + 10);
        await expectLater(
          () => analyzer.analyzeMealImage(oversized, config: liveConfig),
          throwsA(
            isA<AiAnalysisException>().having(
              (e) => e.failure.type,
              'type',
              AppFailureType.invalidInput,
            ),
          ),
        );
      },
    );

    test(
      'maps timeout, quota, offline, blocked, and invalid JSON without retries',
      () async {
        var calls = 0;
        late Future<String?> Function() nextBehavior;

        final analyzer = FirebaseMealAnalyzer(
          firebaseReady: true,
          invoker:
              ({
                required model,
                required systemInstruction,
                required generationConfig,
                required contents,
              }) {
                calls++;
                return nextBehavior();
              },
        );

        nextBehavior = () => Future.error(TimeoutException('30s'));
        await expectLater(
          () => analyzer.analyzeMealImage(_sampleJpeg(), config: liveConfig),
          throwsA(
            isA<AiAnalysisException>().having(
              (e) => e.failure.type,
              'type',
              AppFailureType.timeout,
            ),
          ),
        );
        expect(calls, 1);

        nextBehavior = () => Future.error(QuotaExceeded('429 secret-detail'));
        await expectLater(
          () => analyzer.analyzeMealImage(_sampleJpeg(), config: liveConfig),
          throwsA(
            isA<AiAnalysisException>()
                .having((e) => e.failure.type, 'type', AppFailureType.quota)
                .having(
                  (e) => e.failure.code,
                  'no raw leak',
                  isNot(contains('secret-detail')),
                ),
          ),
        );

        nextBehavior = () => Future.error(const SocketException('offline'));
        await expectLater(
          () => analyzer.analyzeMealImage(_sampleJpeg(), config: liveConfig),
          throwsA(
            isA<AiAnalysisException>().having(
              (e) => e.failure.type,
              'type',
              AppFailureType.offline,
            ),
          ),
        );

        nextBehavior = () => Future.error(FirebaseAIException('safety'));
        await expectLater(
          () => analyzer.analyzeMealImage(_sampleJpeg(), config: liveConfig),
          throwsA(
            isA<AiAnalysisException>().having(
              (e) => e.failure.type,
              'type',
              AppFailureType.blocked,
            ),
          ),
        );

        nextBehavior = () async => 'not-json';
        await expectLater(
          () => analyzer.analyzeMealImage(_sampleJpeg(), config: liveConfig),
          throwsA(
            isA<AiAnalysisException>().having(
              (e) => e.failure.type,
              'type',
              AppFailureType.invalidResponse,
            ),
          ),
        );
      },
    );
  });

  group('AiAnalysisCoordinator & UsdaCatalogMatcher', () {
    test('enforces consent, single-flight lock, daily local limit, and USDA matching', () async {
      final db = AppDatabase(NativeDatabase.memory());
      final jsonStr = File('assets/foods/usda_core_v1.json').readAsStringSync();
      await FoodCatalogSeeder(db)
          .seedFromJsonString(jsonStr, nowUtc: DateTime.utc(2026, 12, 9));

      final clock = _FixedClock(DateTime(2026, 12, 9, 12, 0));
      const rc = _StaticRemoteConfig(
        AiRemoteConfig(
          aiEnabled: true,
          aiModel: 'gemini-2.5-flash-lite',
          dailyLocalLimit: 2,
        ),
      );
      final completer = Completer<AiMealContractResponse>();
      var callCount = 0;
      final analyzer = _CallbackMealAnalyzer((_) {
        callCount++;
        if (callCount == 1) {
          return completer.future;
        }
        return Future.value(
          const AiMealContractResponse(
            schemaVersion: 1,
            status: AiContractStatus.ok,
            mealName: 'Chicken & Mystery Sauce',
            ingredients: [
              AiContractIngredient(
                namePl: 'Pierś z kurczaka pieczona',
                searchEn: 'Chicken breast roasted',
                grams: 150,
                uncertainty: AiUncertainty.medium,
              ),
              AiContractIngredient(
                namePl: 'Sos tajemniczy',
                searchEn: 'unicorn sauce',
                grams: null,
                uncertainty: AiUncertainty.high,
              ),
            ],
            warnings: ['Check sauce oil.'],
          ),
        );
      });

      final coordinator = AiAnalysisCoordinator(
        analyzer: analyzer,
        remoteConfig: rc,
        matcher: UsdaCatalogMatcher(DriftFoodCatalogRepository(db)),
        clock: clock,
      );

      var used = 0;

      // Consent required.
      await expectLater(
        () => coordinator.analyze(
          image: _sampleJpeg(),
          consentGranted: false,
          attemptsUsedOnDay: (_) => used,
          onAttemptStarted: (_) async => used++,
          languageCode: 'en',
        ),
        throwsA(
          isA<AiAnalysisException>().having(
            (e) => e.failure.type,
            'type',
            AppFailureType.blocked,
          ),
        ),
      );

      // Single-flight lock blocks parallel request.
      final first = coordinator.analyze(
        image: _sampleJpeg(),
        consentGranted: true,
        attemptsUsedOnDay: (_) => used,
        onAttemptStarted: (_) async => used++,
        languageCode: 'en',
      );
      await Future<void>.delayed(Duration.zero);
      expect(coordinator.isInFlight, isTrue);

      await expectLater(
        () => coordinator.analyze(
          image: _sampleJpeg(),
          consentGranted: true,
          attemptsUsedOnDay: (_) => used,
          onAttemptStarted: (_) async => used++,
          languageCode: 'en',
        ),
        throwsA(
          isA<AiAnalysisException>().having(
            (e) => e.failure.code,
            'code',
            'already_running',
          ),
        ),
      );

      completer.complete(
        const AiMealContractResponse(
          schemaVersion: 1,
          status: AiContractStatus.noFood,
          mealName: null,
          ingredients: [],
          warnings: [],
        ),
      );
      expect(await first, isA<AiAnalysisNoFood>());
      expect(used, 1);

      // 2nd attempt succeeds and matches USDA + flags unmatched/null grams.
      final second = await coordinator.analyze(
        image: _sampleJpeg(),
        consentGranted: true,
        attemptsUsedOnDay: (_) => used,
        onAttemptStarted: (_) async => used++,
        languageCode: 'en',
      );
      expect(second, isA<AiAnalysisSuccess>());
      final draft = (second as AiAnalysisSuccess).draft;
      expect(draft.draftItems.length, 2);
      expect(draft.draftItems[0].isIncomplete, isFalse);
      expect(draft.draftItems[0].item.kcal100g, 165.0);
      expect(draft.draftItems[1].needsGrams, isTrue);
      expect(draft.draftItems[1].needsNutritionMatch, isTrue);
      expect(used, 2);

      // 3rd attempt blocked by local daily limit (2).
      await expectLater(
        () => coordinator.analyze(
          image: _sampleJpeg(),
          consentGranted: true,
          attemptsUsedOnDay: (_) => used,
          onAttemptStarted: (_) async => used++,
          languageCode: 'en',
        ),
        throwsA(
          isA<AiAnalysisException>().having(
            (e) => e.failure.type,
            'type',
            AppFailureType.quota,
          ),
        ),
      );
      expect(callCount, 2);

      await db.close();
    });
  });
}

final class _StaticRemoteConfig implements RemoteConfigService {
  const _StaticRemoteConfig(this.currentConfig);
  @override
  final AiRemoteConfig currentConfig;
  @override
  Future<void> refreshInBackground() async {}
}

final class _CallbackMealAnalyzer implements MealAnalyzer {
  _CallbackMealAnalyzer(this._cb);
  final Future<AiMealContractResponse> Function(ProcessedMealImage) _cb;
  @override
  Future<AiMealContractResponse> analyzeMealImage(
    ProcessedMealImage image, {
    required AiRemoteConfig config,
  }) => _cb(image);
}
