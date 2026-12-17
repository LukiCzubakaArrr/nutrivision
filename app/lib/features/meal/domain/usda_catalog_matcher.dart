import 'package:nutrivision/features/meal/domain/ai_meal_contract.dart';
import 'package:nutrivision/features/meal/domain/meal_draft.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/meal/domain/meal_repository.dart';
import 'package:uuid/uuid.dart';

/// Matches AI-recognized ingredients strictly against the local USDA catalog (`docs/AI_INTEGRATION.md`).
/// Never substitutes zeros or AI-invented calories when no catalog match is found.
final class UsdaCatalogMatcher {
  const UsdaCatalogMatcher(this._catalog);

  final FoodCatalogRepository _catalog;

  Future<MealDraft> buildDraftFromAiResponse(
    AiMealContractResponse response, {
    required String languageCode,
    MealCategory defaultCategory = MealCategory.lunch,
  }) async {
    const uuid = Uuid();
    final draftItems = <MealDraftItem>[];

    for (var i = 0; i < response.ingredients.length; i++) {
      final aiItem = response.ingredients[i];
      final matched = await _findBestMatch(aiItem);
      final displayName = languageCode == 'pl'
          ? aiItem.namePl
          : aiItem.searchEn;

      if (matched != null) {
        draftItems.add(
          MealDraftItem(
            item: MealItem(
              id: uuid.v4(),
              mealId: '',
              name: languageCode == 'pl' ? matched.namePl : matched.nameEn,
              grams: aiItem.grams ?? 0,
              kcal100g: matched.kcal100g,
              protein100g: matched.protein100g,
              fat100g: matched.fat100g,
              carbs100g: matched.carbs100g,
              foodId: matched.id,
              nutritionSource: 'AI • ${matched.provenance}',
              position: i,
            ),
            needsGrams: aiItem.grams == null,
            needsNutritionMatch: false,
            uncertainty: aiItem.uncertainty,
          ),
        );
      } else {
        // Never invent 100g nutrition values or treat missing nutrition as 0 kcal.
        draftItems.add(
          MealDraftItem(
            item: MealItem(
              id: uuid.v4(),
              mealId: '',
              name: displayName,
              grams: aiItem.grams ?? 0,
              kcal100g: 0,
              protein100g: 0,
              fat100g: 0,
              carbs100g: 0,
              nutritionSource: 'AI (unmatched — select USDA or enter 100 g)',
              position: i,
            ),
            needsGrams: aiItem.grams == null,
            needsNutritionMatch: true,
            uncertainty: aiItem.uncertainty,
          ),
        );
      }
    }

    return MealDraft(
      title: response.mealName ?? '',
      category: defaultCategory,
      source: MealSource.ai,
      draftItems: draftItems,
      warnings: response.warnings,
    );
  }

  Future<FoodCatalogItem?> _findBestMatch(AiContractIngredient aiItem) async {
    final queries = <String>[
      aiItem.searchEn.trim(),
      aiItem.namePl.trim(),
      ...aiItem.searchEn
          .trim()
          .split(RegExp(r'\s+'))
          .where((token) => token.length >= 3),
    ];

    for (final q in queries) {
      if (q.isEmpty) {
        continue;
      }
      final hits = await _catalog.search(q, limit: 10);
      if (hits.isNotEmpty) {
        return _rankBest(hits, aiItem);
      }
    }
    return null;
  }

  FoodCatalogItem _rankBest(
    List<FoodCatalogItem> candidates,
    AiContractIngredient aiItem,
  ) {
    final enLower = aiItem.searchEn.toLowerCase();
    final plLower = aiItem.namePl.toLowerCase();
    final tokens = enLower
        .split(RegExp(r'[\s,]+'))
        .where((t) => t.length >= 2)
        .toList(growable: false);

    var best = candidates.first;
    var bestScore = -1;

    for (final candidate in candidates) {
      final cEn = candidate.nameEn.toLowerCase();
      final cPl = candidate.namePl.toLowerCase();
      var score = 0;
      if (cEn == enLower || cPl == plLower) {
        score += 100;
      }
      for (final token in tokens) {
        if (cEn.contains(token)) {
          score += 10;
        }
      }
      if (cPl.contains(plLower)) {
        score += 20;
      }
      if (score > bestScore) {
        bestScore = score;
        best = candidate;
      }
    }
    return best;
  }
}
