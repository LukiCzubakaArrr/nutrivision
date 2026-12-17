/// Reference nutritional values per 100 g edible portion.
final class NutritionPer100g {
  const NutritionPer100g({
    required this.kcal,
    required this.proteinG,
    required this.fatG,
    required this.carbsG,
  });

  final double kcal;
  final double proteinG;
  final double fatG;
  final double carbsG;
}

/// Calculated nutritional values for a portion or meal total.
final class NutritionTotals {
  const NutritionTotals({
    required this.kcal,
    required this.proteinG,
    required this.fatG,
    required this.carbsG,
  });

  static const zero = NutritionTotals(kcal: 0, proteinG: 0, fatG: 0, carbsG: 0);

  final double kcal;
  final double proteinG;
  final double fatG;
  final double carbsG;
}

/// Pure domain nutrition math following `docs/DATABASE.md` and `docs/TESTING.md`.
abstract final class NutritionCalculator {
  static const double maxSingleItemGrams = 5000.0;

  /// Validates that [grams] is finite, > 0, and <= [maxSingleItemGrams].
  static void validateGrams(double grams) {
    if (!grams.isFinite || grams <= 0 || grams > maxSingleItemGrams) {
      throw ArgumentError.value(
        grams,
        'grams',
        'Grams must be a finite number in (0, $maxSingleItemGrams].',
      );
    }
  }

  /// Validates that [value] is finite and >= 0.
  static void validateNonNegative(double value, String fieldName) {
    if (!value.isFinite || value < 0) {
      throw ArgumentError.value(
        value,
        fieldName,
        'Value must be finite and non-negative.',
      );
    }
  }

  /// Computes portion nutrition using `nutrient = grams / 100 * nutrient_100g`.
  /// Preserves `kcal` directly from [per100g.kcal] without forcing 4/4/9 parity.
  static NutritionTotals computeForPortion({
    required double grams,
    required NutritionPer100g per100g,
  }) {
    validateGrams(grams);
    validateNonNegative(per100g.kcal, 'kcal');
    validateNonNegative(per100g.proteinG, 'proteinG');
    validateNonNegative(per100g.fatG, 'fatG');
    validateNonNegative(per100g.carbsG, 'carbsG');

    final factor = grams / 100.0;
    return NutritionTotals(
      kcal: factor * per100g.kcal,
      proteinG: factor * per100g.proteinG,
      fatG: factor * per100g.fatG,
      carbsG: factor * per100g.carbsG,
    );
  }

  /// Sums an iterable of [NutritionTotals].
  static NutritionTotals sumItems(Iterable<NutritionTotals> items) {
    var kcal = 0.0;
    var protein = 0.0;
    var fat = 0.0;
    var carbs = 0.0;
    for (final item in items) {
      kcal += item.kcal;
      protein += item.proteinG;
      fat += item.fatG;
      carbs += item.carbsG;
    }
    return NutritionTotals(
      kcal: kcal,
      proteinG: protein,
      fatG: fat,
      carbsG: carbs,
    );
  }

  /// Remaining calories against [goalKcal] (can be negative when exceeded).
  static double? remainingKcal({
    required double? goalKcal,
    required double consumedKcal,
  }) {
    if (goalKcal == null) {
      return null;
    }
    validateNonNegative(goalKcal, 'goalKcal');
    validateNonNegative(consumedKcal, 'consumedKcal');
    return goalKcal - consumedKcal;
  }

  /// Computes average over [windowDays] counting ONLY days present in [dailyValues]
  /// (missing entries are distinguished from 0). Returns `null` if no days have entries.
  static double? averageForDaysWithEntries({
    required Map<String, double> dailyValues,
    required List<String> windowDays,
  }) {
    var sum = 0.0;
    var count = 0;
    for (final day in windowDays) {
      final value = dailyValues[day];
      if (value != null && value.isFinite) {
        sum += value;
        count++;
      }
    }
    if (count == 0) {
      return null;
    }
    return sum / count;
  }
}
