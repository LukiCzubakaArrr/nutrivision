import 'package:nutrivision/core/nutrition/nutrition_calculator.dart';

/// Meal category enum matching `docs/PRD.md` (F10) and `docs/DATABASE.md`.
enum MealCategory { breakfast, lunch, dinner, snack }

/// Origin of a persisted meal record (`docs/DATABASE.md`).
enum MealSource { manual, ai, demo }

/// Pure domain food catalog entry.
final class FoodCatalogItem {
  const FoodCatalogItem({
    required this.id,
    required this.namePl,
    required this.nameEn,
    required this.kcal100g,
    required this.protein100g,
    required this.fat100g,
    required this.carbs100g,
    required this.source,
    required this.provenance,
    this.externalId,
  });

  final String id;
  final String namePl;
  final String nameEn;
  final double kcal100g;
  final double protein100g;
  final double fat100g;
  final double carbs100g;
  final String source;
  final String? externalId;
  final String provenance;

  NutritionPer100g get per100g => NutritionPer100g(
    kcal: kcal100g,
    proteinG: protein100g,
    fatG: fat100g,
    carbsG: carbs100g,
  );
}

/// Pure domain meal ingredient with snapshot 100 g values.
final class MealItem {
  const MealItem({
    required this.id,
    required this.mealId,
    required this.name,
    required this.grams,
    required this.kcal100g,
    required this.protein100g,
    required this.fat100g,
    required this.carbs100g,
    required this.nutritionSource,
    required this.position,
    this.foodId,
  });

  final String id;
  final String mealId;
  final String name;
  final double grams;
  final double kcal100g;
  final double protein100g;
  final double fat100g;
  final double carbs100g;
  final String? foodId;
  final String nutritionSource;
  final int position;

  NutritionTotals get totals => NutritionCalculator.computeForPortion(
    grams: grams,
    per100g: NutritionPer100g(
      kcal: kcal100g,
      proteinG: protein100g,
      fatG: fat100g,
      carbsG: carbs100g,
    ),
  );
}

/// Pure domain logged meal with its ordered items.
final class MealRecord {
  const MealRecord({
    required this.id,
    required this.title,
    required this.category,
    required this.eatenAtUtc,
    required this.localDay,
    required this.source,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.items,
  });

  final String id;
  final String title;
  final MealCategory category;
  final DateTime eatenAtUtc;
  final String localDay;
  final MealSource source;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  final List<MealItem> items;

  NutritionTotals get totals =>
      NutritionCalculator.sumItems(items.map((item) => item.totals));
}
