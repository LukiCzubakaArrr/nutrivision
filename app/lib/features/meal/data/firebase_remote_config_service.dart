import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:nutrivision/features/meal/domain/ai_remote_config.dart';

/// Firebase Remote Config wrapper with 12h cache, strict local bounds,
/// and non-blocking background refresh (`docs/AI_INTEGRATION.md`).
final class FirebaseRemoteConfigService implements RemoteConfigService {
  FirebaseRemoteConfigService({required this.firebaseReady, this.remoteConfig});

  static const String keyAiEnabled = 'ai_enabled';
  static const String keyAiModel = 'ai_model';
  static const String keyDailyLocalLimit = 'daily_local_limit';
  static const String keyImageMaxSide = 'image_max_side';
  static const String keyMaxOutputTokens = 'max_output_tokens';

  final bool firebaseReady;
  final FirebaseRemoteConfig? remoteConfig;
  AiRemoteConfig _lastValid = const AiRemoteConfig();

  @override
  AiRemoteConfig get currentConfig => _lastValid;

  @override
  Future<void> refreshInBackground() async {
    if (!firebaseReady) {
      return;
    }
    try {
      final rc = remoteConfig ?? FirebaseRemoteConfig.instance;
      await rc.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 15),
          minimumFetchInterval: const Duration(hours: 12),
        ),
      );
      await rc.setDefaults(const {
        keyAiEnabled: AiRemoteConfig.defaultAiEnabled,
        keyAiModel: AiRemoteConfig.defaultAiModel,
        keyDailyLocalLimit: AiRemoteConfig.defaultDailyLocalLimit,
        keyImageMaxSide: AiRemoteConfig.defaultImageMaxSide,
        keyMaxOutputTokens: AiRemoteConfig.defaultMaxOutputTokens,
      });
      await rc.fetchAndActivate();
      _lastValid = AiRemoteConfig.fromRaw(
        aiEnabled: rc.getBool(keyAiEnabled),
        aiModel: rc.getString(keyAiModel),
        dailyLocalLimit: rc.getInt(keyDailyLocalLimit),
        imageMaxSide: rc.getInt(keyImageMaxSide),
        maxOutputTokens: rc.getInt(keyMaxOutputTokens),
      );
    } catch (_) {
      // Retain last known valid configuration on fetch failure or stale/bad types.
    }
  }
}
