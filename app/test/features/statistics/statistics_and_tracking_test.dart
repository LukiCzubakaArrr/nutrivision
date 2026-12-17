import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/features/hydration/data/drift_hydration_repository.dart';
import 'package:nutrivision/features/hydration/domain/water_entry.dart';
import 'package:nutrivision/features/meal/data/drift_meal_repository.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/statistics/domain/statistics_aggregator.dart';
import 'package:nutrivision/features/weight/data/drift_weight_repository.dart';
import 'package:nutrivision/features/weight/domain/weight_entry.dart';

MealRecord _meal({
  required String id,
  required String localDay,
  required double kcal100g,
  double protein100g = 10,
  double fat100g = 5,
  double carbs100g = 20,
}) {
  final utc = DateTime.parse('${localDay}T12:00:00Z');
  return MealRecord(
    id: id,
    title: 'Meal $id',
    category: MealCategory.lunch,
    eatenAtUtc: utc,
    localDay: localDay,
    source: MealSource.manual,
    createdAtUtc: utc,
    updatedAtUtc: utc,
    items: [
      MealItem(
        id: 'item-$id',
        mealId: id,
        name: 'Item',
        grams: 100,
        kcal100g: kcal100g,
        protein100g: protein100g,
        fat100g: fat100g,
        carbs100g: carbs100g,
        nutritionSource: 'manual',
        position: 0,
      ),
    ],
  );
}

void main() {
  group('StatisticsAggregator', () {
    test('7-day window crosses month boundary, distinguishes null vs 0, and averages only days with entries', () {
      final endDate = DateTime(2026, 3, 3, 18, 0);
      final summary = StatisticsAggregator.aggregate(
        endDate: endDate,
        days: 7,
        meals: [
          _meal(
            id: 'm1',
            localDay: '2026-02-25',
            kcal100g: 2000,
            protein100g: 100,
            fat100g: 60,
            carbs100g: 250,
          ),
          // Explicit zero-kcal meal must count as a day with an entry.
          _meal(
            id: 'm2',
            localDay: '2026-03-01',
            kcal100g: 0,
            protein100g: 0,
            fat100g: 0,
            carbs100g: 0,
          ),
          _meal(
            id: 'm3',
            localDay: '2026-03-03',
            kcal100g: 1000,
            protein100g: 50,
            fat100g: 30,
            carbs100g: 110,
          ),
          // Outside window (older than 7 days) must be ignored.
          _meal(id: 'old', localDay: '2026-02-24', kcal100g: 5000),
        ],
        waterTotalsByDay: const {
          '2026-02-26': 1500,
          '2026-03-03': 2500,
          '2026-02-20': 3000,
        },
        weightEntries: [
          WeightEntry(
            id: 'w1',
            measuredAtUtc: DateTime.utc(2026, 2, 26, 7, 0),
            localDay: '2026-02-26',
            kg: 76.0,
          ),
          // Same day later measurement supersedes earlier one.
          WeightEntry(
            id: 'w2',
            measuredAtUtc: DateTime.utc(2026, 2, 26, 20, 0),
            localDay: '2026-02-26',
            kg: 75.4,
          ),
          WeightEntry(
            id: 'w3',
            measuredAtUtc: DateTime.utc(2026, 3, 2, 8, 0),
            localDay: '2026-03-02',
            kg: 75.0,
          ),
        ],
      );

      expect(summary.days, 7);
      expect(summary.points.length, 7);
      expect(summary.points.first.localDay, '2026-02-25');
      expect(summary.points.last.localDay, '2026-03-03');
      expect(summary.isEmpty, isFalse);

      // Missing day (2026-02-27) stays null; explicit 0 meal (2026-03-01) is non-null.
      final missingDay = summary.points.firstWhere(
        (p) => p.localDay == '2026-02-27',
      );
      expect(missingDay.nutrition, isNull);
      expect(missingDay.waterMl, isNull);
      expect(missingDay.weightKg, isNull);

      final zeroMealDay = summary.points.firstWhere(
        (p) => p.localDay == '2026-03-01',
      );
      expect(zeroMealDay.nutrition, isNotNull);
      expect(zeroMealDay.nutrition!.kcal, 0);

      // Averages strictly divide by daysWithEntries (3 for meals, 2 for water).
      expect(summary.daysWithMeals, 3);
      expect(summary.avgKcal, closeTo(1000.0, 0.01));
      expect(summary.avgProteinG, closeTo(50.0, 0.01));
      expect(summary.avgFatG, closeTo(30.0, 0.01));
      expect(summary.avgCarbsG, closeTo(120.0, 0.01));

      expect(summary.daysWithWater, 2);
      expect(summary.avgWaterMl, closeTo(2000.0, 0.01));

      expect(summary.daysWithWeight, 2);
      expect(summary.points[1].weightKg, 75.4);
      expect(summary.latestWeightKg, 75.0);
    });

    test(
      '30-day window across DST transition aggregates exact 30 calendar days',
      () {
        final endDate = DateTime(2026, 3, 31, 12, 0);
        final summary = StatisticsAggregator.aggregate(
          endDate: endDate,
          days: 30,
          meals: [
            _meal(id: 'd1', localDay: '2026-03-02', kcal100g: 1800),
            _meal(id: 'd2', localDay: '2026-03-29', kcal100g: 2200),
          ],
          waterTotalsByDay: const {'2026-03-31': 2000},
          weightEntries: const [],
        );

        expect(summary.days, 30);
        expect(summary.points.length, 30);
        expect(summary.points.first.localDay, '2026-03-02');
        expect(summary.points.last.localDay, '2026-03-31');
        expect(summary.daysWithMeals, 2);
        expect(summary.avgKcal, closeTo(2000.0, 0.01));
        expect(summary.daysWithWater, 1);
        expect(summary.avgWaterMl, 2000.0);
        expect(summary.latestWeightKg, isNull);
      },
    );

    test('empty window sets isEmpty and null averages', () {
      final summary = StatisticsAggregator.aggregate(
        endDate: DateTime(2026, 6, 10),
        days: 7,
        meals: const [],
        waterTotalsByDay: const {},
        weightEntries: const [],
      );

      expect(summary.isEmpty, isTrue);
      expect(summary.avgKcal, isNull);
      expect(summary.avgWaterMl, isNull);
      expect(summary.latestWeightKg, isNull);
    });
  });

  group(
    'DriftHydrationRepository & DriftWeightRepository & Meal window query',
    () {
      late AppDatabase db;
      late DriftHydrationRepository waterRepo;
      late DriftWeightRepository weightRepo;
      late DriftMealRepository mealRepo;

      setUp(() {
        db = AppDatabase(NativeDatabase.memory());
        waterRepo = DriftHydrationRepository(db);
        weightRepo = DriftWeightRepository(db);
        mealRepo = DriftMealRepository(db);
      });

      tearDown(() async {
        await db.close();
      });

      test('DriftHydrationRepository validates bounds, sums daily totals, streams, and deletes', () async {
        await expectLater(
          waterRepo.addEntry(
            WaterEntry(
              id: 'bad-zero',
              consumedAtUtc: DateTime.utc(2026, 6, 10, 9),
              localDay: '2026-06-10',
              ml: 0,
            ),
          ),
          throwsArgumentError,
        );
        await expectLater(
          waterRepo.addEntry(
            WaterEntry(
              id: 'bad-huge',
              consumedAtUtc: DateTime.utc(2026, 6, 10, 9),
              localDay: '2026-06-10',
              ml: 10001,
            ),
          ),
          throwsArgumentError,
        );

        await waterRepo.addEntry(
          WaterEntry(
            id: 'w1',
            consumedAtUtc: DateTime.utc(2026, 6, 10, 8),
            localDay: '2026-06-10',
            ml: 250,
          ),
        );
        await waterRepo.addEntry(
          WaterEntry(
            id: 'w2',
            consumedAtUtc: DateTime.utc(2026, 6, 10, 12),
            localDay: '2026-06-10',
            ml: 500,
          ),
        );
        await waterRepo.addEntry(
          WaterEntry(
            id: 'w3',
            consumedAtUtc: DateTime.utc(2026, 6, 9, 10),
            localDay: '2026-06-09',
            ml: 150,
          ),
        );

        final dayEntries = await waterRepo.getEntriesForDay('2026-06-10');
        expect(dayEntries.map((e) => e.id).toList(), ['w2', 'w1']);

        final totals = await waterRepo.getDailyTotalsForDays([
          '2026-06-09',
          '2026-06-10',
          '2026-06-11',
        ]);
        expect(totals, {'2026-06-09': 150, '2026-06-10': 750});

        await waterRepo.deleteEntry('w2');
        final afterDelete = await waterRepo.getEntriesForDay('2026-06-10');
        expect(afterDelete.map((e) => e.id).toList(), ['w1']);
      });

      test('DriftWeightRepository validates bounds and supports create, edit, and delete', () async {
        await expectLater(
          weightRepo.saveEntry(
            WeightEntry(
              id: 'bad-zero',
              measuredAtUtc: DateTime.utc(2026, 6, 10, 8),
              localDay: '2026-06-10',
              kg: 0,
            ),
          ),
          throwsArgumentError,
        );
        await expectLater(
          weightRepo.saveEntry(
            WeightEntry(
              id: 'bad-max',
              measuredAtUtc: DateTime.utc(2026, 6, 10, 8),
              localDay: '2026-06-10',
              kg: 500.1,
            ),
          ),
          throwsArgumentError,
        );
        await expectLater(
          weightRepo.saveEntry(
            WeightEntry(
              id: 'bad-nan',
              measuredAtUtc: DateTime.utc(2026, 6, 10, 8),
              localDay: '2026-06-10',
              kg: double.nan,
            ),
          ),
          throwsArgumentError,
        );

        await weightRepo.saveEntry(
          WeightEntry(
            id: 'wt-1',
            measuredAtUtc: DateTime.utc(2026, 6, 9, 8),
            localDay: '2026-06-09',
            kg: 76.2,
          ),
        );
        await weightRepo.saveEntry(
          WeightEntry(
            id: 'wt-2',
            measuredAtUtc: DateTime.utc(2026, 6, 10, 8),
            localDay: '2026-06-10',
            kg: 75.8,
          ),
        );

        // Edit existing entry by id.
        await weightRepo.saveEntry(
          WeightEntry(
            id: 'wt-2',
            measuredAtUtc: DateTime.utc(2026, 6, 10, 8),
            localDay: '2026-06-10',
            kg: 75.5,
          ),
        );

        final windowEntries = await weightRepo.getEntriesForDays([
          '2026-06-09',
          '2026-06-10',
        ]);
        expect(windowEntries.map((e) => e.kg).toList(), [76.2, 75.5]);

        await weightRepo.deleteEntry('wt-1');
        final remaining = await weightRepo.watchAllEntries().first;
        expect(remaining.map((e) => e.id).toList(), ['wt-2']);
      });

      test('DriftMealRepository.getMealsForDays returns meals and items strictly for requested days', () async {
        await mealRepo.saveMeal(
          _meal(id: 'm-in-1', localDay: '2026-06-09', kcal100g: 450),
        );
        await mealRepo.saveMeal(
          _meal(id: 'm-in-2', localDay: '2026-06-10', kcal100g: 600),
        );
        await mealRepo.saveMeal(
          _meal(id: 'm-out', localDay: '2026-06-01', kcal100g: 900),
        );

        final empty = await mealRepo.getMealsForDays(const []);
        expect(empty, isEmpty);

        final result = await mealRepo.getMealsForDays(const [
          '2026-06-09',
          '2026-06-10',
        ]);
        expect(result.map((m) => m.id).toList(), ['m-in-2', 'm-in-1']);
        expect(result.last.items.single.kcal100g, 450);
      });
    },
  );
}
