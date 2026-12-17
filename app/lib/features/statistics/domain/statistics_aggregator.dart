import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/core/nutrition/nutrition_calculator.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/weight/domain/weight_entry.dart';

/// Per-day point in a 7 or 30 day statistics window.
/// `nutrition`, `waterMl`, and `weightKg` remain `null` when no entries exist
/// so missing days are explicitly distinguished from `0`.
final class DailyStatsPoint {
  const DailyStatsPoint({
    required this.localDay,
    required this.nutrition,
    required this.waterMl,
    required this.weightKg,
  });

  final String localDay;
  final NutritionTotals? nutrition;
  final int? waterMl;
  final double? weightKg;
}

/// Aggregated statistics for a 7 or 30 calendar day window (`F11`, `docs/DATABASE.md`).
final class WindowStatsSummary {
  const WindowStatsSummary({
    required this.days,
    required this.points,
    required this.daysWithMeals,
    required this.daysWithWater,
    required this.daysWithWeight,
    required this.avgKcal,
    required this.avgProteinG,
    required this.avgFatG,
    required this.avgCarbsG,
    required this.avgWaterMl,
    required this.latestWeightKg,
  });

  final int days;
  final List<DailyStatsPoint> points;
  final int daysWithMeals;
  final int daysWithWater;
  final int daysWithWeight;
  final double? avgKcal;
  final double? avgProteinG;
  final double? avgFatG;
  final double? avgCarbsG;
  final double? avgWaterMl;
  final double? latestWeightKg;

  bool get isEmpty =>
      daysWithMeals == 0 && daysWithWater == 0 && daysWithWeight == 0;
}

/// Pure domain aggregator computing 7/30 day windows and averages strictly over days with entries.
abstract final class StatisticsAggregator {
  static WindowStatsSummary aggregate({
    required DateTime endDate,
    required int days,
    required List<MealRecord> meals,
    required Map<String, int> waterTotalsByDay,
    required List<WeightEntry> weightEntries,
  }) {
    final windowDays = LocalDay.windowEndingAt(endDate, days);
    final mealsByDay = <String, List<MealRecord>>{};
    for (final meal in meals) {
      mealsByDay.putIfAbsent(meal.localDay, () => []).add(meal);
    }

    // Use latest measurement per day if multiple exist on the same local_day.
    final weightByDay = <String, WeightEntry>{};
    for (final entry in weightEntries) {
      final existing = weightByDay[entry.localDay];
      if (existing == null ||
          entry.measuredAtUtc.isAfter(existing.measuredAtUtc)) {
        weightByDay[entry.localDay] = entry;
      }
    }

    final kcalMap = <String, double>{};
    final proteinMap = <String, double>{};
    final fatMap = <String, double>{};
    final carbsMap = <String, double>{};
    final waterMap = <String, double>{};

    final points = <DailyStatsPoint>[];
    var daysWithMeals = 0;
    var daysWithWater = 0;
    var daysWithWeight = 0;
    double? latestWeightKg;

    for (final day in windowDays) {
      final dayMeals = mealsByDay[day];
      NutritionTotals? dayNutrition;
      if (dayMeals != null && dayMeals.isNotEmpty) {
        dayNutrition = NutritionCalculator.sumItems(
          dayMeals.map((m) => m.totals),
        );
        kcalMap[day] = dayNutrition.kcal;
        proteinMap[day] = dayNutrition.proteinG;
        fatMap[day] = dayNutrition.fatG;
        carbsMap[day] = dayNutrition.carbsG;
        daysWithMeals++;
      }

      final waterMl = waterTotalsByDay[day];
      if (waterMl != null && waterMl > 0) {
        waterMap[day] = waterMl.toDouble();
        daysWithWater++;
      }

      final weight = weightByDay[day];
      if (weight != null) {
        daysWithWeight++;
        latestWeightKg = weight.kg;
      }

      points.add(
        DailyStatsPoint(
          localDay: day,
          nutrition: dayNutrition,
          waterMl: (waterMl != null && waterMl > 0) ? waterMl : null,
          weightKg: weight?.kg,
        ),
      );
    }

    return WindowStatsSummary(
      days: days,
      points: List<DailyStatsPoint>.unmodifiable(points),
      daysWithMeals: daysWithMeals,
      daysWithWater: daysWithWater,
      daysWithWeight: daysWithWeight,
      avgKcal: NutritionCalculator.averageForDaysWithEntries(
        dailyValues: kcalMap,
        windowDays: windowDays,
      ),
      avgProteinG: NutritionCalculator.averageForDaysWithEntries(
        dailyValues: proteinMap,
        windowDays: windowDays,
      ),
      avgFatG: NutritionCalculator.averageForDaysWithEntries(
        dailyValues: fatMap,
        windowDays: windowDays,
      ),
      avgCarbsG: NutritionCalculator.averageForDaysWithEntries(
        dailyValues: carbsMap,
        windowDays: windowDays,
      ),
      avgWaterMl: NutritionCalculator.averageForDaysWithEntries(
        dailyValues: waterMap,
        windowDays: windowDays,
      ),
      latestWeightKg: latestWeightKg,
    );
  }
}
