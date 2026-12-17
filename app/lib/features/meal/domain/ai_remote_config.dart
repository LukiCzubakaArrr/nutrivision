/// Validated and range-clamped Remote Config values for Firebase AI Logic (`docs/AI_INTEGRATION.md`).
final class AiRemoteConfig {
  const AiRemoteConfig({
    this.aiEnabled = defaultAiEnabled,
    this.aiModel = defaultAiModel,
    this.dailyLocalLimit = defaultDailyLocalLimit,
    this.imageMaxSide = defaultImageMaxSide,
    this.maxOutputTokens = defaultMaxOutputTokens,
  });

  static const bool defaultAiEnabled = false;
  static const String defaultAiModel = '';
  static const int defaultDailyLocalLimit = 5;
  static const int defaultImageMaxSide = 768;
  static const int defaultMaxOutputTokens = 1024;

  static const int minDailyLocalLimit = 1;
  static const int maxDailyLocalLimit = 20;
  static const int minImageMaxSide = 256;
  static const int maxImageMaxSide = 1536;
  static const int minOutputTokens = 256;
  static const int maxOutputTokensBound = 2048;

  static final RegExp _safeModelIdPattern = RegExp(r'^[a-zA-Z0-9._-]{3,64}$');

  final bool aiEnabled;
  final String aiModel;
  final int dailyLocalLimit;
  final int imageMaxSide;
  final int maxOutputTokens;

  /// True only when live AI is enabled by Remote Config AND a valid model identifier is set.
  bool get isLiveReady => aiEnabled && aiModel.isNotEmpty;

  /// Validates and clamps untrusted Remote Config values safely.
  factory AiRemoteConfig.fromRaw({
    bool? aiEnabled,
    String? aiModel,
    int? dailyLocalLimit,
    int? imageMaxSide,
    int? maxOutputTokens,
  }) {
    final trimmedModel = (aiModel ?? defaultAiModel).trim();
    final safeModel = _safeModelIdPattern.hasMatch(trimmedModel)
        ? trimmedModel
        : defaultAiModel;

    return AiRemoteConfig(
      aiEnabled: (aiEnabled ?? defaultAiEnabled) && safeModel.isNotEmpty,
      aiModel: safeModel,
      dailyLocalLimit: (dailyLocalLimit ?? defaultDailyLocalLimit).clamp(
        minDailyLocalLimit,
        maxDailyLocalLimit,
      ),
      imageMaxSide: (imageMaxSide ?? defaultImageMaxSide).clamp(
        minImageMaxSide,
        maxImageMaxSide,
      ),
      maxOutputTokens: (maxOutputTokens ?? defaultMaxOutputTokens).clamp(
        minOutputTokens,
        maxOutputTokensBound,
      ),
    );
  }
}

/// Abstract Remote Config reader so tests can simulate kill-switch, bad configs, and stale cache.
abstract interface class RemoteConfigService {
  AiRemoteConfig get currentConfig;
  Future<void> refreshInBackground();
}
