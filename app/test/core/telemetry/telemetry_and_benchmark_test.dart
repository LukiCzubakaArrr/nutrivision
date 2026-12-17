import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/telemetry/crash_reporter.dart';
import 'package:nutrivision/core/telemetry/log_sanitizer.dart';
import 'package:nutrivision/features/meal/domain/ai_benchmark.dart';
import 'package:nutrivision/features/settings/data/drift_settings_repository.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';

void main() {
  group('LogSanitizer & CrashReporter privacy controls', () {
    test(
      'redacts API keys, Bearer tokens, emails, paths, base64 images, and JSON',
      () {
        const raw =
            r'Failed uploading C:\Users\JanKowalski\meal.jpg file:///data/user/0/app/cache/pic.png '
            'for jan.kowalski@example.com with key AIzaSyD_1234567890ABCDEFGH '
            'and Bearer secret_token_123 payload data:image/jpeg;base64,/9j/4AAQSkZJRg== '
            '{"ingredients":[{"name":"chicken"}]}';

        final sanitized = LogSanitizer.sanitizeMessage(raw);

        expect(sanitized, isNot(contains('JanKowalski')));
        expect(sanitized, isNot(contains('meal.jpg')));
        expect(sanitized, isNot(contains('/data/user')));
        expect(sanitized, isNot(contains('jan.kowalski@example.com')));
        expect(sanitized, isNot(contains('AIzaSyD')));
        expect(sanitized, isNot(contains('secret_token_123')));
        expect(sanitized, isNot(contains('/9j/4AAQ')));
        expect(sanitized, isNot(contains('chicken')));
        expect(sanitized, contains('<redacted-path>'));
        expect(sanitized, contains('<redacted-email>'));
        expect(sanitized, contains('<redacted-key>'));
        expect(sanitized, contains('<redacted-token>'));
        expect(sanitized, contains('<redacted-image>'));
        expect(sanitized, contains('<redacted-json>'));
      },
    );

    test('caps sanitized diagnostics at LogSanitizer.maxLength and summarizes errors cleanly', () {
      final longErr = StateError('Prefix ${'x' * 500}');
      final summary = LogSanitizer.summarizeError(longErr);
      expect(
        summary.length,
        lessThanOrEqualTo(
          LogSanitizer.maxLength + 'Bad state: StateError: '.length,
        ),
      );
      expect(summary, contains('StateError'));
    });

    test(
      'FirebaseCrashReporter remains inactive when Firebase is unconfigured',
      () async {
        final reporter = FirebaseCrashReporter(firebaseReady: false);
        expect(reporter.isCollectionEnabled, isFalse);

        await reporter.setCollectionEnabled(true);
        expect(reporter.isCollectionEnabled, isFalse);

        // Must safely no-op without throwing.
        await reporter.recordError(
          Exception('C:\\private\\photo.jpg'),
          StackTrace.empty,
        );
        reporter.installGlobalHandlers();
      },
    );

    test('Settings crashlyticsConsentGranted defaults to false and persists in Drift', () async {
      final db = AppDatabase(NativeDatabase.memory());
      try {
        final repo = DriftSettingsRepository(db);
        final initial = await repo.load();
        expect(initial.crashlyticsConsentGranted, isFalse);

        await repo.save(
          const AppSettings(
            onboardingDone: true,
            crashlyticsConsentGranted: true,
          ),
        );
        final loaded = await repo.load();
        expect(loaded.crashlyticsConsentGranted, isTrue);
      } finally {
        await db.close();
      }
    });
  });

  group('AiBenchmarkEvaluator', () {
    test('computes MAE grams, MAE kcal, missing rate, recall, median, and p95 latencies', () {
      final samples = [
        const AiBenchmarkSample(
          id: 's1',
          category: AiBenchmarkCategory.simple,
          referenceGrams: 150,
          estimatedGrams: 180,
          referenceKcal: 300,
          estimatedKcal: 340,
          expectedIngredientCount: 2,
          matchedIngredientCount: 2,
          latencyMs: 1200,
        ),
        const AiBenchmarkSample(
          id: 's2',
          category: AiBenchmarkCategory.polish,
          referenceGrams: 250,
          estimatedGrams: 240,
          referenceKcal: 500,
          estimatedKcal: 460,
          expectedIngredientCount: 4,
          matchedIngredientCount: 3,
          latencyMs: 1800,
        ),
        const AiBenchmarkSample(
          id: 's3',
          category: AiBenchmarkCategory.sauces,
          expectedIngredientCount: 2,
          matchedIngredientCount: 0,
          latencyMs: 2500,
          isMissingEstimation: true,
        ),
        const AiBenchmarkSample(
          id: 's4',
          category: AiBenchmarkCategory.noFood,
          expectedIngredientCount: 0,
          matchedIngredientCount: 0,
          latencyMs: 900,
        ),
      ];

      final report = AiBenchmarkEvaluator.evaluate(samples);
      expect(report.sampleCount, 4);
      expect(report.maeGrams, closeTo(20.0, 0.001));
      expect(report.maeKcal, closeTo(40.0, 0.001));
      expect(report.missingRate, closeTo(0.25, 0.001));
      expect(report.ingredientRecall, closeTo(5 / 8, 0.001));
      expect(report.medianLatencyMs, closeTo(1500.0, 0.001));
      expect(report.p95LatencyMs, 2500);
    });

    test('returns null averages and zero missing rate on empty dataset', () {
      final report = AiBenchmarkEvaluator.evaluate(const []);
      expect(report.sampleCount, 0);
      expect(report.maeGrams, isNull);
      expect(report.maeKcal, isNull);
      expect(report.missingRate, 0);
      expect(report.medianLatencyMs, isNull);
    });
  });
}
