import 'package:flutter/widgets.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';

/// Shared localization helpers for meal enums so labels stay consistent across UI.
String localizedMealCategory(BuildContext context, MealCategory category) {
  final l10n = context.l10n;
  return switch (category) {
    MealCategory.breakfast => l10n.mealCategoryBreakfast,
    MealCategory.lunch => l10n.mealCategoryLunch,
    MealCategory.dinner => l10n.mealCategoryDinner,
    MealCategory.snack => l10n.mealCategorySnack,
  };
}

String localizedMealSource(BuildContext context, MealSource source) {
  final l10n = context.l10n;
  return switch (source) {
    MealSource.manual => l10n.mealSourceManual,
    MealSource.ai => l10n.mealSourceAi,
    MealSource.demo => l10n.mealSourceDemo,
  };
}
