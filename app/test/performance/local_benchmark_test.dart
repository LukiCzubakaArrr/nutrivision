import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/database/food_catalog_seeder.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/features/hydration/data/drift_hydration_repository.dart';
import 'package:nutrivision/features/hydration/domain/water_entry.dart';
import 'package:nutrivision/features/meal/data/drift_meal_repository.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/statistics/domain/statistics_aggregator.dart';
import 'package:nutrivision/features/weight/data/drift_weight_repository.dart';
import 'package:nutrivision/features/weight/domain/weight_entry.dart';

void main() {
  test('Offline local performance benchmark completes queries and aggregation well under 1 second', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final db = AppDatabase(NativeDatabase.memory());

    try {
      final seedSw = Stopwatch()..start();
      await FoodCatalogSeeder(db)
          .seedFromAsset(nowUtc: DateTime.utc(2026, 6, 15));
      seedSw.stop();

      final mealRepo = DriftMealRepository(db);
      final waterRepo = DriftHydrationRepository(db);
      final weightRepo = DriftWeightRepository(db);

      final endDate = DateTime(2026, 6, 15, 12);
      final days = LocalDay.windowEndingAt(endDate, 30);

      for (var d = 0; d < days.length; d++) {
        final day = days[d];
        final dayUtc = LocalDay.parse(day).toUtc();
        for (var m = 0; m < 4; m++) {
          final mealId = 'bench-meal-$d-$m';
          await mealRepo.saveMeal(
            MealRecord(
              id: mealId,
              title: 'Meal $m',
              category: MealCategory.values[m % 4],
              eatenAtUtc: dayUtc.add(Duration(hours: 8 + m * 3)),
              localDay: day,
              source: MealSource.manual,
              createdAtUtc: dayUtc,
              updatedAtUtc: dayUtc,
              items: [
                for (var i = 0; i < 3; i++)
                  MealItem(
                    id: 'bench-item-$d-$m-$i',
                    mealId: mealId,
                    name: 'Ingredient $i',
                    grams: 120,
                    kcal100g: 150,
                    protein100g: 12,
                    fat100g: 4,
                    carbs100g: 16,
                    nutritionSource: 'USDA',
                    position: i,
                  ),
              ],
            ),
          );
        }
        await waterRepo.addEntry(
          WaterEntry(
            id: 'bench-water-$d',
            consumedAtUtc: dayUtc.add(const Duration(hours: 10)),
            localDay: day,
            ml: 1800,
          ),
        );
        await weightRepo.saveEntry(
          WeightEntry(
            id: 'bench-weight-$d',
            measuredAtUtc: dayUtc.add(const Duration(hours: 7)),
            localDay: day,
            kg: 75.0 - d * 0.02,
          ),
        );
      }

      final dashSw = Stopwatch()..start();
      final todayMeals = await mealRepo.getMealsForDay(days.last);
      final todayWater = await waterRepo.getEntriesForDay(days.last);
      dashSw.stop();

      final statsSw = Stopwatch()..start();
      final meals = await mealRepo.getMealsForDays(days);
      final water = await waterRepo.getDailyTotalsForDays(days);
      final weights = await weightRepo.getEntriesForDays(days);
      final summary = StatisticsAggregator.aggregate(
        endDate: endDate,
        days: 30,
        meals: meals,
        waterTotalsByDay: water,
        weightEntries: weights,
      );
      statsSw.stop();

      expect(todayMeals.length, 4);
      expect(todayWater.single.ml, 1800);
      expect(summary.daysWithMeals, 30);
      expect(summary.daysWithWater, 30);
      expect(summary.daysWithWeight, 30);

      // Performance target (`docs/PRD.md`): local dashboard query < 1000 ms.
      expect(seedSw.elapsedMilliseconds, lessThan(1000));
      expect(dashSw.elapsedMilliseconds, lessThan(1000));
      expect(statsSw.elapsedMilliseconds, lessThan(1000));
    } finally {
      await db.close();
    }
  });
}
