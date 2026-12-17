import 'package:nutrivision/features/meal/domain/meal_models.dart';

/// Heuristic uncertainty level returned for an estimated ingredient.
enum IngredientUncertainty { low, medium, high }

/// Pure domain model for a sample demo ingredient with local 100 g reference values.
final class DemoIngredientPreview {
  const DemoIngredientPreview({
    required this.foodId,
    required this.namePl,
    required this.nameEn,
    required this.grams,
    required this.kcalPer100g,
    required this.proteinPer100g,
    required this.fatPer100g,
    required this.carbsPer100g,
    required this.sourceLabel,
    required this.uncertainty,
  });

  final String foodId;
  final String namePl;
  final String nameEn;
  final double grams;
  final double kcalPer100g;
  final double proteinPer100g;
  final double fatPer100g;
  final double carbsPer100g;
  final String sourceLabel;
  final IngredientUncertainty uncertainty;

  double get kcal => (grams / 100.0) * kcalPer100g;
  double get proteinG => (grams / 100.0) * proteinPer100g;
  double get fatG => (grams / 100.0) * fatPer100g;
  double get carbsG => (grams / 100.0) * carbsPer100g;

  String localizedName(String languageCode) =>
      languageCode == 'pl' ? namePl : nameEn;
}

/// Pure domain model for an offline demo meal fixture.
final class DemoMealPreview {
  const DemoMealPreview({
    required this.id,
    required this.assetPath,
    required this.category,
    required this.titlePl,
    required this.titleEn,
    required this.ingredients,
    required this.warningsPl,
    required this.warningsEn,
  });

  final String id;
  final String assetPath;
  final MealCategory category;
  final String titlePl;
  final String titleEn;
  final List<DemoIngredientPreview> ingredients;
  final List<String> warningsPl;
  final List<String> warningsEn;

  double get totalKcal =>
      ingredients.fold<double>(0, (sum, item) => sum + item.kcal);

  double get totalProteinG =>
      ingredients.fold<double>(0, (sum, item) => sum + item.proteinG);

  double get totalFatG =>
      ingredients.fold<double>(0, (sum, item) => sum + item.fatG);

  double get totalCarbsG =>
      ingredients.fold<double>(0, (sum, item) => sum + item.carbsG);

  String localizedTitle(String languageCode) =>
      languageCode == 'pl' ? titlePl : titleEn;

  List<String> localizedWarnings(String languageCode) =>
      languageCode == 'pl' ? warningsPl : warningsEn;
}
