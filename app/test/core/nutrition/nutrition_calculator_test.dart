import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/core/nutrition/nutrition_calculator.dart';

void main() {
  group('NutritionCalculator', () {
    test('computes 150 g * 200 kcal/100 g = 300 kcal and preserves kcal', () {
      const per100g = NutritionPer100g(
        kcal: 200,
        proteinG: 10,
        fatG: 5,
        carbsG: 20,
      );
      final totals = NutritionCalculator.computeForPortion(
        grams: 150,
        per100g: per100g,
      );

      expect(totals.kcal, closeTo(300.0, 0.0001));
      expect(totals.proteinG, closeTo(15.0, 0.0001));
      expect(totals.fatG, closeTo(7.5, 0.0001));
      expect(totals.carbsG, closeTo(30.0, 0.0001));
    });

    test('handles zero nutrient values without error', () {
      const zero = NutritionPer100g(kcal: 0, proteinG: 0, fatG: 0, carbsG: 0);
      final totals = NutritionCalculator.computeForPortion(
        grams: 100,
        per100g: zero,
      );
      expect(totals.kcal, 0);
      expect(totals.proteinG, 0);
    });

    test('rejects non-positive, oversized, and non-finite grams', () {
      const valid = NutritionPer100g(
        kcal: 100,
        proteinG: 10,
        fatG: 2,
        carbsG: 10,
      );
      expect(
        () => NutritionCalculator.computeForPortion(grams: 0, per100g: valid),
        throwsArgumentError,
      );
      expect(
        () => NutritionCalculator.computeForPortion(grams: -5, per100g: valid),
        throwsArgumentError,
      );
      expect(
        () =>
            NutritionCalculator.computeForPortion(grams: 5001, per100g: valid),
        throwsArgumentError,
      );
      expect(
        () => NutritionCalculator.computeForPortion(
          grams: double.nan,
          per100g: valid,
        ),
        throwsArgumentError,
      );
      expect(
        () => NutritionCalculator.computeForPortion(
          grams: double.infinity,
          per100g: valid,
        ),
        throwsArgumentError,
      );
    });

    test('rejects negative or non-finite nutrient_100g values', () {
      expect(
        () => NutritionCalculator.computeForPortion(
          grams: 100,
          per100g: const NutritionPer100g(
            kcal: -1,
            proteinG: 0,
            fatG: 0,
            carbsG: 0,
          ),
        ),
        throwsArgumentError,
      );
      expect(
        () => NutritionCalculator.computeForPortion(
          grams: 100,
          per100g: const NutritionPer100g(
            kcal: double.nan,
            proteinG: 0,
            fatG: 0,
            carbsG: 0,
          ),
        ),
        throwsArgumentError,
      );
    });

    test(
      'calculates remaining kcal including negative excess and null goal',
      () {
        expect(
          NutritionCalculator.remainingKcal(goalKcal: null, consumedKcal: 500),
          isNull,
        );
        expect(
          NutritionCalculator.remainingKcal(goalKcal: 2000, consumedKcal: 1500),
          500,
        );
        expect(
          NutritionCalculator.remainingKcal(goalKcal: 2000, consumedKcal: 2350),
          -350,
        );
      },
    );

    test('averages only days with entries, distinguishing missing from 0', () {
      final window = LocalDay.windowEndingAt(DateTime(2026, 3, 30), 7);
      expect(window.length, 7);
      expect(window.first, '2026-03-24');
      expect(window.last, '2026-03-30');

      final avg = NutritionCalculator.averageForDaysWithEntries(
        dailyValues: {'2026-03-24': 2000, '2026-03-26': 0, '2026-03-30': 1000},
        windowDays: window,
      );
      expect(avg, closeTo(1000.0, 0.0001));

      expect(
        NutritionCalculator.averageForDaysWithEntries(
          dailyValues: const {},
          windowDays: window,
        ),
        isNull,
      );
    });
  });

  group('LocalDay', () {
    test('builds 7 and 30 calendar days across DST and month boundaries', () {
      // Covers typical European spring-forward weekend in late March.
      final window30 = LocalDay.windowEndingAt(
        DateTime(2026, 4, 2, 23, 45),
        30,
      );
      expect(window30.length, 30);
      expect(window30.toSet().length, 30);
      expect(window30.first, '2026-03-04');
      expect(window30.last, '2026-04-02');
    });

    test('validates local_day format', () {
      expect(LocalDay.parse('2026-12-09'), DateTime(2026, 12, 9));
      expect(() => LocalDay.parse('2026-02-30'), throwsFormatException);
      expect(() => LocalDay.parse('invalid'), throwsFormatException);
    });
  });
}
