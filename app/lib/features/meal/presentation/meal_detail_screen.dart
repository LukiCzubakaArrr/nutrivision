import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/meal/presentation/meal_localization.dart';

/// Displays meal breakdown, source metadata, edit action, and confirmed deletion (F10).
class MealDetailScreen extends ConsumerStatefulWidget {
  const MealDetailScreen({required this.mealId, super.key});

  final String mealId;

  @override
  ConsumerState<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends ConsumerState<MealDetailScreen> {
  MealRecord? _meal;
  bool _loading = true;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final loaded = await ref
        .read(mealRepositoryProvider)
        .getMealById(widget.mealId);
    if (mounted) {
      setState(() {
        _meal = loaded;
        _loading = false;
      });
    }
  }

  Future<void> _editMeal() async {
    final saved = await context.push<bool>(
      '${AppRoutes.review}?mealId=${Uri.encodeComponent(widget.mealId)}',
    );
    if (saved == true && mounted) {
      await _load();
    }
  }

  Future<void> _deleteMeal() async {
    if (_deleting) {
      return;
    }
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.mealDeleteConfirmTitle),
        content: Text(l10n.mealDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.mealCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.mealDeleteButton),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _deleting = true);
    try {
      await ref.read(mealRepositoryProvider).deleteMeal(widget.mealId);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.mealDeletedMessage)));
        context.pop();
      }
    } finally {
      if (mounted) {
        setState(() => _deleting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.mealDetailTitle)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final meal = _meal;
    if (meal == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.mealDetailTitle)),
        body: Center(child: Text(l10n.mealNotFound)),
      );
    }

    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final kcalFmt = NumberFormat.decimalPatternDigits(
      locale: localeTag,
      decimalDigits: 0,
    );
    final macroFmt = NumberFormat.decimalPatternDigits(
      locale: localeTag,
      decimalDigits: 1,
    );
    final dateTimeLabel = DateFormat.yMMMd(localeTag)
        .add_Hm()
        .format(meal.eatenAtUtc.toLocal());
    final totals = meal.totals;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.mealDetailTitle),
        actions: [
          IconButton(
            onPressed: _editMeal,
            tooltip: l10n.mealEditButton,
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            onPressed: _deleting ? null : _deleteMeal,
            tooltip: l10n.mealDeleteButton,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            meal.title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                label: Text(localizedMealCategory(context, meal.category)),
                visualDensity: VisualDensity.compact,
              ),
              Chip(
                label: Text(localizedMealSource(context, meal.source)),
                visualDensity: VisualDensity.compact,
              ),
              Chip(
                label: Text(dateTimeLabel),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.demoKcalValue(kcalFmt.format(totals.kcal)),
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: theme.colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.demoMacroSummary(
                      macroFmt.format(totals.proteinG),
                      macroFmt.format(totals.fatG),
                      macroFmt.format(totals.carbsG),
                    ),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(l10n.demoIngredientsTitle, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final item in meal.items) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.name,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.demoGramsValue(macroFmt.format(item.grams)),
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${l10n.demoKcalValue(kcalFmt.format(item.totals.kcal))} • '
                      '${l10n.demoMacroSummary(macroFmt.format(item.totals.proteinG), macroFmt.format(item.totals.fatG), macroFmt.format(item.totals.carbsG))}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.demoSourceLabel(item.nutritionSource),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _editMeal,
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(l10n.mealEditButton),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: _deleting ? null : _deleteMeal,
                  icon: const Icon(Icons.delete_outline),
                  label: Text(l10n.mealDeleteButton),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
