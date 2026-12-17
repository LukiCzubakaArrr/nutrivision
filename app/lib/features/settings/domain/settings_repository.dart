import 'package:nutrivision/features/settings/domain/app_settings.dart';

/// Abstract local settings and reset contract.
abstract interface class SettingsRepository {
  Future<AppSettings> load();
  Stream<AppSettings> watch();
  Future<void> save(AppSettings settings);
  Future<void> resetAllLocalData();
}
