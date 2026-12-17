import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/app.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/clock/app_clock.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/database/food_catalog_seeder.dart';
import 'package:nutrivision/core/firebase/firebase_bootstrap.dart';
import 'package:nutrivision/core/telemetry/crash_reporter.dart';
import 'package:nutrivision/features/meal/data/firebase_remote_config_service.dart';
import 'package:nutrivision/features/settings/data/drift_settings_repository.dart';

/// Initializes local SQLite/Drift database, USDA core catalog, persisted settings,
/// and optional Firebase services without ever blocking offline cold start.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  const clock = SystemAppClock();
  final database = AppDatabase.defaults();

  await FoodCatalogSeeder(database).seedFromAsset(nowUtc: clock.now());
  final initialSettings = await DriftSettingsRepository(database).load();

  final firebaseStatus = await FirebaseBootstrap.initializeSafely();
  final firebaseReady = firebaseStatus == FirebaseBootstrapStatus.initialized;
  final crashReporter = FirebaseCrashReporter(firebaseReady: firebaseReady);
  await crashReporter.setCollectionEnabled(
    initialSettings.crashlyticsConsentGranted,
  );
  crashReporter.installGlobalHandlers();

  final remoteConfig = FirebaseRemoteConfigService(
    firebaseReady: firebaseReady,
  );
  // Non-blocking background fetch with 12h cache.
  unawaited(remoteConfig.refreshInBackground());

  runApp(
    ProviderScope(
      overrides: [
        appClockProvider.overrideWithValue(clock),
        appDatabaseProvider.overrideWithValue(database),
        initialAppSettingsProvider.overrideWithValue(initialSettings),
        firebaseBootstrapStatusProvider.overrideWithValue(firebaseStatus),
        crashReporterProvider.overrideWithValue(crashReporter),
        remoteConfigServiceProvider.overrideWithValue(remoteConfig),
      ],
      child: const NutriVisionApp(),
    ),
  );
}
