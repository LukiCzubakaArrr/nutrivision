import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/core/nutrition/nutrition_calculator.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/meal/presentation/day_selector_bar.dart';
import 'package:nutrivision/features/meal/presentation/meal_localization.dart';

/// Daily meal diary grouped by meal category (F10).
class DiaryScreen extends ConsumerWidget {
  const DiaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final selectedDay = ref.watch(selectedLocalDayProvider);
    final mealsAsync = ref.watch(mealsForDayProvider(selectedDay));

    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final kcalFmt = NumberFormat.decimalPatternDigits(
      locale: localeTag,
      decimalDigits: 0,
    );
    final macroFmt = NumberFormat.decimalPatternDigits(
      locale: localeTag,
      decimalDigits: 1,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.diaryTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          const DaySelectorBar(),
          const SizedBox(height: 12),
          mealsAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, _) => Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(l10n.loadErrorGeneric),
              ),
            ),
            data: (meals) {
              if (meals.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      l10n.diaryEmpty,
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                );
              }

              final byCategory = <MealCategory, List<MealRecord>>{};
              for (final m in meals) {
                byCategory.putIfAbsent(m.category, () => []).add(m);
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final category in MealCategory.values)
                    if (byCategory[category] != null) ...[
                      _CategorySection(
                        category: category,
                        meals: byCategory[category]!,
                        kcalFmt: kcalFmt,
                        macroFmt: macroFmt,
                      ),
                      const SizedBox(height: 16),
                    ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  const _CategorySection({
    required this.category,
    required this.meals,
    required this.kcalFmt,
    required this.macroFmt,
  });

  final MealCategory category;
  final List<MealRecord> meals;
  final NumberFormat kcalFmt;
  final NumberFormat macroFmt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final categoryTotals = NutritionCalculator.sumItems(
      meals.map((m) => m.totals),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              localizedMealCategory(context, category),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              l10n.demoKcalValue(kcalFmt.format(categoryTotals.kcal)),
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final meal in meals) ...[
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              title: Text(meal.title),
              subtitle: Text(
                '${l10n.mealItemsCount(meal.items.length)} • '
                '${l10n.demoMacroSummary(macroFmt.format(meal.totals.proteinG), macroFmt.format(meal.totals.fatG), macroFmt.format(meal.totals.carbsG))}',
              ),
              trailing: Text(
                l10n.demoKcalValue(kcalFmt.format(meal.totals.kcal)),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              onTap: () => context.push('${AppRoutes.meal}/${meal.id}'),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}
