import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/features/demo/data/demo_fixtures.dart';
import 'package:nutrivision/features/demo/domain/demo_meal_preview.dart';
import 'package:nutrivision/features/demo/presentation/demo_badge_banner.dart';
import 'package:nutrivision/features/meal/domain/ai_meal_contract.dart';
import 'package:nutrivision/features/meal/domain/meal_draft.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:uuid/uuid.dart';

/// Explicit offline Demo Mode preview screen (F16) with 3 samples and edit/save handoff.
class DemoShellScreen extends StatefulWidget {
  const DemoShellScreen({super.key});

  @override
  State<DemoShellScreen> createState() => _DemoShellScreenState();
}

class _DemoShellScreenState extends State<DemoShellScreen> {
  int _selectedIndex = 0;

  Future<void> _editAndSave(DemoMealPreview meal, String langCode) async {
    const uuid = Uuid();
    final draft = MealDraft(
      title: meal.localizedTitle(langCode),
      category: meal.category,
      source: MealSource.demo,
      warnings: meal.localizedWarnings(langCode),
      draftItems: [
        for (var i = 0; i < meal.ingredients.length; i++)
          MealDraftItem(
            item: MealItem(
              id: uuid.v4(),
              mealId: '',
              name: meal.ingredients[i].localizedName(langCode),
              grams: meal.ingredients[i].grams,
              kcal100g: meal.ingredients[i].kcalPer100g,
              protein100g: meal.ingredients[i].proteinPer100g,
              fat100g: meal.ingredients[i].fatPer100g,
              carbs100g: meal.ingredients[i].carbsPer100g,
              foodId: meal.ingredients[i].foodId,
              nutritionSource: meal.ingredients[i].sourceLabel,
              position: i,
            ),
            uncertainty: switch (meal.ingredients[i].uncertainty) {
              IngredientUncertainty.low => AiUncertainty.low,
              IngredientUncertainty.medium => AiUncertainty.medium,
              IngredientUncertainty.high => AiUncertainty.high,
            },
          ),
      ],
    );

    final saved = await context.push<bool>(AppRoutes.review, extra: draft);
    if (saved == true && mounted) {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context);
    final langCode = locale.languageCode;
    final localeName = locale.toLanguageTag();

    final meal = DemoFixtures.all[_selectedIndex];
    final warnings = meal.localizedWarnings(langCode);
    final kcalFmt = NumberFormat.decimalPatternDigits(
      locale: localeName,
      decimalDigits: 0,
    );
    final macroFmt = NumberFormat.decimalPatternDigits(
      locale: localeName,
      decimalDigits: 1,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.demoModeTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const DemoBadgeBanner(),
          const SizedBox(height: 12),
          Text(l10n.demoSampleSelectorLabel, style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < DemoFixtures.all.length; i++)
                ChoiceChip(
                  label: Text(DemoFixtures.all[i].localizedTitle(langCode)),
                  selected: _selectedIndex == i,
                  onSelected: (_) => setState(() => _selectedIndex = i),
                ),
            ],
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 240),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                meal.assetPath,
                fit: BoxFit.cover,
                semanticLabel: meal.localizedTitle(langCode),
                errorBuilder: (context, _, _) => Container(
                  height: 180,
                  color: theme.colorScheme.surfaceContainerHighest,
                  child: const Center(
                    child: Icon(Icons.restaurant_outlined, size: 48),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.demoEstimateDisclaimer,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.demoOfflineNotice,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            meal.localizedTitle(langCode),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.demoTotalsTitle, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Text(
                    l10n.demoKcalValue(kcalFmt.format(meal.totalKcal)),
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.demoMacroSummary(
                      macroFmt.format(meal.totalProteinG),
                      macroFmt.format(meal.totalFatG),
                      macroFmt.format(meal.totalCarbsG),
                    ),
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          for (final warning in warnings) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: theme.colorScheme.secondary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(warning, style: theme.textTheme.bodyMedium),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text(l10n.demoIngredientsTitle, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final item in meal.ingredients) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.localizedName(langCode),
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.demoGramsValue(kcalFmt.format(item.grams)),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${l10n.demoKcalValue(kcalFmt.format(item.kcal))} • '
                      '${l10n.demoMacroSummary(macroFmt.format(item.proteinG), macroFmt.format(item.fatG), macroFmt.format(item.carbsG))}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Chip(
                          label: Text(_uncertaintyLabel(context, item)),
                          visualDensity: VisualDensity.compact,
                        ),
                        Chip(
                          label: Text(l10n.demoSourceLabel(item.sourceLabel)),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => _editAndSave(meal, langCode),
            icon: const Icon(Icons.edit_note),
            label: Text(l10n.demoEditAndSaveCta),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => context.go(AppRoutes.home),
            child: Text(l10n.demoExitCta),
          ),
        ],
      ),
    );
  }

  String _uncertaintyLabel(BuildContext context, DemoIngredientPreview item) {
    final l10n = context.l10n;
    return switch (item.uncertainty) {
      IngredientUncertainty.low => l10n.uncertaintyLow,
      IngredientUncertainty.medium => l10n.uncertaintyMedium,
      IngredientUncertainty.high => l10n.uncertaintyHigh,
    };
  }
}
