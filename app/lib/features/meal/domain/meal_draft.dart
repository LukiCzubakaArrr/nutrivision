import 'package:nutrivision/features/meal/domain/ai_meal_contract.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';

/// Draft wrapper for an ingredient in `MealEditorScreen` that may still need
/// portion grams (`grams == null` from AI) or manual 100 g nutrition matching.
final class MealDraftItem {
  const MealDraftItem({
    required this.item,
    this.needsGrams = false,
    this.needsNutritionMatch = false,
    this.uncertainty,
  });

  final MealItem item;
  final bool needsGrams;
  final bool needsNutritionMatch;
  final AiUncertainty? uncertainty;

  bool get isIncomplete => needsGrams || needsNutritionMatch || item.grams <= 0;
}

/// Pre-filled meal draft handed to `MealEditorScreen` from Demo Mode or AI analysis.
final class MealDraft {
  const MealDraft({
    required this.title,
    required this.category,
    required this.source,
    required this.draftItems,
    this.warnings = const [],
  });

  final String title;
  final MealCategory category;
  final MealSource source;
  final List<MealDraftItem> draftItems;
  final List<String> warnings;
}
