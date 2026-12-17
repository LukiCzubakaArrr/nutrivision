import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrivision/core/clock/app_clock.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/firebase/firebase_bootstrap.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/core/storage/temp_file_cleaner.dart';
import 'package:nutrivision/core/telemetry/crash_reporter.dart';
import 'package:nutrivision/features/hydration/data/drift_hydration_repository.dart';
import 'package:nutrivision/features/hydration/domain/hydration_repository.dart';
import 'package:nutrivision/features/hydration/domain/water_entry.dart';
import 'package:nutrivision/features/meal/data/device_media_capture.dart';
import 'package:nutrivision/features/meal/data/drift_meal_repository.dart';
import 'package:nutrivision/features/meal/data/firebase_meal_analyzer.dart';
import 'package:nutrivision/features/meal/data/firebase_remote_config_service.dart';
import 'package:nutrivision/features/meal/data/flutter_image_processor.dart';
import 'package:nutrivision/features/meal/domain/ai_analysis_coordinator.dart';
import 'package:nutrivision/features/meal/domain/ai_remote_config.dart';
import 'package:nutrivision/features/meal/domain/image_processor.dart';
import 'package:nutrivision/features/meal/domain/meal_analyzer.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/meal/domain/meal_repository.dart';
import 'package:nutrivision/features/meal/domain/media_capture.dart';
import 'package:nutrivision/features/meal/domain/usda_catalog_matcher.dart';
import 'package:nutrivision/features/settings/data/drift_settings_repository.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';
import 'package:nutrivision/features/settings/domain/settings_repository.dart';
import 'package:nutrivision/features/statistics/domain/statistics_aggregator.dart';
import 'package:nutrivision/features/weight/data/drift_weight_repository.dart';
import 'package:nutrivision/features/weight/domain/weight_entry.dart';
import 'package:nutrivision/features/weight/domain/weight_repository.dart';

/// Clock provider injectable for deterministic tests.
final appClockProvider = Provider<AppClock>((ref) => const SystemAppClock());

/// Drift database provider; overridden in [bootstrap] and tests.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.defaults();
  ref.onDispose(db.close);
  return db;
});

/// Preloaded settings snapshot so cold start renders persisted theme/locale immediately.
final initialAppSettingsProvider = Provider<AppSettings>(
  (ref) => const AppSettings(),
);

/// Optional Firebase availability flag; defaults to unconfigured in offline/test builds.
final firebaseBootstrapStatusProvider = Provider<FirebaseBootstrapStatus>(
  (ref) => FirebaseBootstrapStatus.unconfigured,
);

/// Optional Crashlytics reporter disabled until Firebase config & user consent exist.
final crashReporterProvider = Provider<CrashReporter>((ref) {
  final ready =
      ref.watch(firebaseBootstrapStatusProvider) ==
      FirebaseBootstrapStatus.initialized;
  return FirebaseCrashReporter(firebaseReady: ready);
});

final remoteConfigServiceProvider = Provider<RemoteConfigService>((ref) {
  final ready =
      ref.watch(firebaseBootstrapStatusProvider) ==
      FirebaseBootstrapStatus.initialized;
  return FirebaseRemoteConfigService(firebaseReady: ready);
});

final mealAnalyzerProvider = Provider<MealAnalyzer>((ref) {
  final ready =
      ref.watch(firebaseBootstrapStatusProvider) ==
      FirebaseBootstrapStatus.initialized;
  return FirebaseMealAnalyzer(firebaseReady: ready);
});

final usdaCatalogMatcherProvider = Provider<UsdaCatalogMatcher>(
  (ref) => UsdaCatalogMatcher(ref.watch(foodCatalogRepositoryProvider)),
);

final aiAnalysisCoordinatorProvider = Provider<AiAnalysisCoordinator>((ref) {
  return AiAnalysisCoordinator(
    analyzer: ref.watch(mealAnalyzerProvider),
    remoteConfig: ref.watch(remoteConfigServiceProvider),
    matcher: ref.watch(usdaCatalogMatcherProvider),
    clock: ref.watch(appClockProvider),
  );
});

final tempFileCleanerProvider = Provider<TempFileCleaner>(
  (ref) => const SystemTempFileCleaner(),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => DriftSettingsRepository(ref.watch(appDatabaseProvider)),
);

final foodCatalogRepositoryProvider = Provider<FoodCatalogRepository>(
  (ref) => DriftFoodCatalogRepository(ref.watch(appDatabaseProvider)),
);

final mealRepositoryProvider = Provider<MealRepository>(
  (ref) => DriftMealRepository(ref.watch(appDatabaseProvider)),
);

final hydrationRepositoryProvider = Provider<HydrationRepository>(
  (ref) => DriftHydrationRepository(ref.watch(appDatabaseProvider)),
);

final weightRepositoryProvider = Provider<WeightRepository>(
  (ref) => DriftWeightRepository(ref.watch(appDatabaseProvider)),
);

final imageProcessorProvider = Provider<ImageProcessor>(
  (ref) => const FlutterImageProcessor(),
);

final galleryPickerServiceProvider = Provider<GalleryPickerService>(
  (ref) => ImagePickerGalleryService(),
);

typedef CameraSessionFactory = CameraSession Function();

final cameraSessionFactoryProvider = Provider<CameraSessionFactory>(
  (ref) => DeviceCameraSession.new,
);

/// Active local calendar day shared by Dashboard, Diary, and Hydration (`YYYY-MM-DD`).
final selectedLocalDayProvider = NotifierProvider<SelectedDayNotifier, String>(
  SelectedDayNotifier.new,
);

final class SelectedDayNotifier extends Notifier<String> {
  @override
  String build() => LocalDay.fromDateTime(ref.read(appClockProvider).now());

  void setDay(String localDay) => state = localDay;

  void shiftDays(int delta) {
    final current = LocalDay.parse(state);
    final shifted = DateTime(current.year, current.month, current.day + delta);
    state = LocalDay.fromDateTime(shifted);
  }
}

/// Reactive list of meals for a specific `YYYY-MM-DD` local day.
final mealsForDayProvider = StreamProvider.family<List<MealRecord>, String>((
  ref,
  localDay,
) {
  return ref.watch(mealRepositoryProvider).watchMealsForDay(localDay);
});

/// Reactive hydration entries for a specific `YYYY-MM-DD` local day.
final waterEntriesForDayProvider =
    StreamProvider.family<List<WaterEntry>, String>((ref, localDay) {
      return ref
          .watch(hydrationRepositoryProvider)
          .watchEntriesForDay(localDay);
    });

/// Reactive daily water sum in ml for a specific `YYYY-MM-DD` local day.
final waterTotalForDayProvider = StreamProvider.family<int, String>((
  ref,
  localDay,
) {
  final db = ref.watch(appDatabaseProvider);
  final sumExp = db.waterEntriesTable.ml.sum();
  final query = db.selectOnly(db.waterEntriesTable)
    ..addColumns([sumExp])
    ..where(db.waterEntriesTable.localDay.equals(localDay));
  return query.watchSingle().map((row) => row.read(sumExp) ?? 0);
});

/// Reactive full list of recorded body weight entries.
final weightEntriesProvider = StreamProvider<List<WeightEntry>>((ref) {
  return ref.watch(weightRepositoryProvider).watchAllEntries();
});

/// Reactive 7 or 30 day statistics snapshot refreshed whenever meals, water, or weight change.
final windowStatsProvider = StreamProvider.family<WindowStatsSummary, int>((
  ref,
  days,
) {
  final db = ref.watch(appDatabaseProvider);
  final clock = ref.watch(appClockProvider);
  final mealsRepo = ref.watch(mealRepositoryProvider);
  final waterRepo = ref.watch(hydrationRepositoryProvider);
  final weightRepo = ref.watch(weightRepositoryProvider);

  // Trigger recomputation whenever any tracked table changes.
  final triggerStream = db
      .customSelect(
        'SELECT 1',
        readsFrom: {
          db.mealsTable,
          db.mealItemsTable,
          db.waterEntriesTable,
          db.weightEntriesTable,
        },
      )
      .watch();

  return triggerStream.asyncMap((_) async {
    final now = clock.now();
    final windowDays = LocalDay.windowEndingAt(now, days);
    final meals = await mealsRepo.getMealsForDays(windowDays);
    final water = await waterRepo.getDailyTotalsForDays(windowDays);
    final weights = await weightRepo.getEntriesForDays(windowDays);
    return StatisticsAggregator.aggregate(
      endDate: now,
      days: days,
      meals: meals,
      waterTotalsByDay: water,
      weightEntries: weights,
    );
  });
});
