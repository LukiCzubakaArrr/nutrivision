import 'package:nutrivision/features/demo/domain/demo_meal_preview.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';

/// Three static offline fixtures for Stage 4 Demo Mode (F16), backed by local USDA SR Legacy values.
abstract final class DemoFixtures {
  static const DemoMealPreview sampleChickenRiceMeal = DemoMealPreview(
    id: 'demo-chicken-rice-01',
    assetPath: 'assets/demo/chicken_rice.jpg',
    category: MealCategory.lunch,
    titlePl: 'Kurczak z ryżem i brokułami',
    titleEn: 'Chicken with Rice & Broccoli',
    warningsPl: [
      'Ilości ukrytego tłuszczu lub sosu nie da się pewnie ocenić ze zdjęcia.',
    ],
    warningsEn: [
      'Hidden cooking oil or sauce cannot be reliably measured from a photo.',
    ],
    ingredients: [
      DemoIngredientPreview(
        foodId: 'usda_171477',
        namePl: 'Pierś z kurczaka pieczona',
        nameEn: 'Chicken breast, meat only, roasted',
        grams: 150,
        kcalPer100g: 165.0,
        proteinPer100g: 31.0,
        fatPer100g: 3.57,
        carbsPer100g: 0.0,
        sourceLabel: 'Demo • USDA FDC 171477',
        uncertainty: IngredientUncertainty.medium,
      ),
      DemoIngredientPreview(
        foodId: 'usda_168878',
        namePl: 'Ryż biały długoziarnisty gotowany',
        nameEn: 'White rice, long-grain, cooked',
        grams: 180,
        kcalPer100g: 130.0,
        proteinPer100g: 2.69,
        fatPer100g: 0.28,
        carbsPer100g: 28.2,
        sourceLabel: 'Demo • USDA FDC 168878',
        uncertainty: IngredientUncertainty.high,
      ),
      DemoIngredientPreview(
        foodId: 'usda_169967',
        namePl: 'Brokuły gotowane',
        nameEn: 'Broccoli, cooked, boiled, drained',
        grams: 120,
        kcalPer100g: 35.0,
        proteinPer100g: 2.38,
        fatPer100g: 0.41,
        carbsPer100g: 7.18,
        sourceLabel: 'Demo • USDA FDC 169967',
        uncertainty: IngredientUncertainty.low,
      ),
    ],
  );

  static const DemoMealPreview sampleOatmealMeal = DemoMealPreview(
    id: 'demo-oatmeal-02',
    assetPath: 'assets/demo/oatmeal_berries.jpg',
    category: MealCategory.breakfast,
    titlePl: 'Owsianka z bananem i migdałami',
    titleEn: 'Oatmeal with Banana & Almonds',
    warningsPl: [
      'Gęstość owsianki oraz ilość mleka lub wody w misce są szacunkowe.',
    ],
    warningsEn: [
      'Oatmeal density and liquid ratio in the bowl are approximate estimates.',
    ],
    ingredients: [
      DemoIngredientPreview(
        foodId: 'usda_173904',
        namePl: 'Płatki owsiane suche',
        nameEn: 'Oats, regular and quick, dry',
        grams: 60,
        kcalPer100g: 379.0,
        proteinPer100g: 13.2,
        fatPer100g: 6.52,
        carbsPer100g: 67.7,
        sourceLabel: 'Demo • USDA FDC 173904',
        uncertainty: IngredientUncertainty.high,
      ),
      DemoIngredientPreview(
        foodId: 'usda_171265',
        namePl: 'Mleko pełne 3,25%',
        nameEn: 'Milk, whole, 3.25% milkfat',
        grams: 200,
        kcalPer100g: 61.0,
        proteinPer100g: 3.15,
        fatPer100g: 3.25,
        carbsPer100g: 4.8,
        sourceLabel: 'Demo • USDA FDC 171265',
        uncertainty: IngredientUncertainty.medium,
      ),
      DemoIngredientPreview(
        foodId: 'usda_173944',
        namePl: 'Banan surowy',
        nameEn: 'Banana, raw',
        grams: 110,
        kcalPer100g: 89.0,
        proteinPer100g: 1.09,
        fatPer100g: 0.33,
        carbsPer100g: 22.8,
        sourceLabel: 'Demo • USDA FDC 173944',
        uncertainty: IngredientUncertainty.low,
      ),
      DemoIngredientPreview(
        foodId: 'usda_170567',
        namePl: 'Migdały',
        nameEn: 'Almonds, raw',
        grams: 20,
        kcalPer100g: 579.0,
        proteinPer100g: 21.2,
        fatPer100g: 49.9,
        carbsPer100g: 21.6,
        sourceLabel: 'Demo • USDA FDC 170567',
        uncertainty: IngredientUncertainty.medium,
      ),
    ],
  );

  static const DemoMealPreview sampleSalmonMeal = DemoMealPreview(
    id: 'demo-salmon-03',
    assetPath: 'assets/demo/salmon_potatoes.jpg',
    category: MealCategory.dinner,
    titlePl: 'Łosoś pieczony z ziemniakami i pomidorami',
    titleEn: 'Baked Salmon with Potatoes & Tomatoes',
    warningsPl: [
      'Dodatek oliwy przed pieczeniem może istotnie zmienić kaloryczność.',
    ],
    warningsEn: [
      'Oil used during baking can significantly change total calories.',
    ],
    ingredients: [
      DemoIngredientPreview(
        foodId: 'usda_175168',
        namePl: 'Łosoś atlantycki pieczony',
        nameEn: 'Salmon, Atlantic, farmed, cooked, dry heat',
        grams: 160,
        kcalPer100g: 206.0,
        proteinPer100g: 22.1,
        fatPer100g: 12.4,
        carbsPer100g: 0.0,
        sourceLabel: 'Demo • USDA FDC 175168',
        uncertainty: IngredientUncertainty.medium,
      ),
      DemoIngredientPreview(
        foodId: 'usda_170439',
        namePl: 'Ziemniaki gotowane',
        nameEn: 'Potatoes, boiled, cooked in skin',
        grams: 200,
        kcalPer100g: 78.0,
        proteinPer100g: 2.86,
        fatPer100g: 0.1,
        carbsPer100g: 17.2,
        sourceLabel: 'Demo • USDA FDC 170439',
        uncertainty: IngredientUncertainty.medium,
      ),
      DemoIngredientPreview(
        foodId: 'usda_170457',
        namePl: 'Pomidor surowy',
        nameEn: 'Tomatoes, red, ripe, raw',
        grams: 120,
        kcalPer100g: 18.0,
        proteinPer100g: 0.88,
        fatPer100g: 0.2,
        carbsPer100g: 3.89,
        sourceLabel: 'Demo • USDA FDC 170457',
        uncertainty: IngredientUncertainty.low,
      ),
    ],
  );

  static const List<DemoMealPreview> all = [
    sampleChickenRiceMeal,
    sampleOatmealMeal,
    sampleSalmonMeal,
  ];
}
