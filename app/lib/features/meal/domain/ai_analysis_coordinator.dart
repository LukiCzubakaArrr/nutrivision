import 'package:nutrivision/core/clock/app_clock.dart';
import 'package:nutrivision/core/errors/app_failure.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/features/meal/domain/ai_meal_contract.dart';
import 'package:nutrivision/features/meal/domain/ai_remote_config.dart';
import 'package:nutrivision/features/meal/domain/image_processor.dart';
import 'package:nutrivision/features/meal/domain/meal_analyzer.dart';
import 'package:nutrivision/features/meal/domain/meal_draft.dart';
import 'package:nutrivision/features/meal/domain/usda_catalog_matcher.dart';

/// Outcome of an AI meal photo analysis attempt.
sealed class AiAnalysisOutcome {
  const AiAnalysisOutcome();
}

final class AiAnalysisSuccess extends AiAnalysisOutcome {
  const AiAnalysisSuccess(this.draft);
  final MealDraft draft;
}

final class AiAnalysisNoFood extends AiAnalysisOutcome {
  const AiAnalysisNoFood(this.warnings);
  final List<String> warnings;
}

/// Enforces consent, single-flight concurrency lock, local daily UX limit,
/// and maps validated AI responses against the local USDA catalog.
final class AiAnalysisCoordinator {
  AiAnalysisCoordinator({
    required this.analyzer,
    required this.remoteConfig,
    required this.matcher,
    required this.clock,
  });

  final MealAnalyzer analyzer;
  final RemoteConfigService remoteConfig;
  final UsdaCatalogMatcher matcher;
  final AppClock clock;

  bool _inFlight = false;

  bool get isInFlight => _inFlight;

  Future<AiAnalysisOutcome> analyze({
    required ProcessedMealImage image,
    required bool consentGranted,
    required int Function(String localDay) attemptsUsedOnDay,
    required Future<void> Function(String localDay) onAttemptStarted,
    required String languageCode,
  }) async {
    if (_inFlight) {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.invalidInput, code: 'already_running'),
      );
    }

    final config = remoteConfig.currentConfig;
    if (!config.isLiveReady) {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.unavailable, code: 'ai_disabled'),
      );
    }

    if (!consentGranted) {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.blocked, code: 'consent_required'),
      );
    }

    final today = LocalDay.fromDateTime(clock.now());
    if (attemptsUsedOnDay(today) >= config.dailyLocalLimit) {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.quota, code: 'local_daily_limit'),
      );
    }

    _inFlight = true;
    try {
      await onAttemptStarted(today);
      final response = await analyzer.analyzeMealImage(image, config: config);
      if (response.status == AiContractStatus.noFood) {
        return AiAnalysisNoFood(response.warnings);
      }
      final draft = await matcher.buildDraftFromAiResponse(
        response,
        languageCode: languageCode,
      );
      return AiAnalysisSuccess(draft);
    } finally {
      _inFlight = false;
    }
  }
}
