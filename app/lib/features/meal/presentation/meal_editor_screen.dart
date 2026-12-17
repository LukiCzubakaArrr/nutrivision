import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/core/nutrition/nutrition_calculator.dart';
import 'package:nutrivision/features/meal/domain/ai_meal_contract.dart';
import 'package:nutrivision/features/meal/domain/meal_draft.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/meal/presentation/custom_item_dialog.dart';
import 'package:nutrivision/features/meal/presentation/meal_localization.dart';
import 'package:nutrivision/features/meal/presentation/usda_search_sheet.dart';
import 'package:uuid/uuid.dart';

/// Shared meal editor / review screen supporting offline manual creation,
/// demo drafts, AI drafts with incomplete item resolution (F06/F08), and editing.
class MealEditorScreen extends ConsumerStatefulWidget {
  const MealEditorScreen({this.mealId, this.initialDraft, super.key});

  final String? mealId;
  final MealDraft? initialDraft;

  @override
  ConsumerState<MealEditorScreen> createState() => _MealEditorScreenState();
}

class _MealEditorScreenState extends ConsumerState<MealEditorScreen> {
  final _titleController = TextEditingController();
  late String _mealId;
  MealCategory _category = MealCategory.lunch;
  MealSource _source = MealSource.manual;
  DateTime? _eatenAtUtc;
  DateTime? _createdAtUtc;
  String? _localDay;
  List<MealDraftItem> _draftItems = const [];
  List<String> _warnings = const [];
  bool _loadingExisting = false;
  bool _isSaving = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _mealId = widget.mealId ?? const Uuid().v4();
    if (widget.mealId != null) {
      _loadingExisting = true;
      Future.microtask(_loadExisting);
    } else if (widget.initialDraft != null) {
      final draft = widget.initialDraft!;
      _titleController.text = draft.title;
      _category = draft.category;
      _source = draft.source;
      _warnings = draft.warnings;
      _draftItems = draft.draftItems
          .map(
            (d) => MealDraftItem(
              item: MealItem(
                id: d.item.id,
                mealId: _mealId,
                name: d.item.name,
                grams: d.item.grams,
                kcal100g: d.item.kcal100g,
                protein100g: d.item.protein100g,
                fat100g: d.item.fat100g,
                carbs100g: d.item.carbs100g,
                foodId: d.item.foodId,
                nutritionSource: d.item.nutritionSource,
                position: d.item.position,
              ),
              needsGrams: d.needsGrams,
              needsNutritionMatch: d.needsNutritionMatch,
              uncertainty: d.uncertainty,
            ),
          )
          .toList(growable: false);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _loadExisting() async {
    final meal = await ref.read(mealRepositoryProvider).getMealById(_mealId);
    if (!mounted) {
      return;
    }
    if (meal != null) {
      setState(() {
        _titleController.text = meal.title;
        _category = meal.category;
        _source = meal.source;
        _eatenAtUtc = meal.eatenAtUtc;
        _createdAtUtc = meal.createdAtUtc;
        _localDay = meal.localDay;
        _draftItems = meal.items
            .map((item) => MealDraftItem(item: item))
            .toList(growable: false);
        _loadingExisting = false;
      });
    } else {
      setState(() => _loadingExisting = false);
    }
  }

  Future<void> _addFromUsda({int? replaceIndex}) async {
    final pos = replaceIndex ?? _draftItems.length;
    final added = await showModalBottomSheet<MealItem>(
      context: context,
      isScrollControlled: true,
      builder: (_) => UsdaSearchSheet(mealId: _mealId, position: pos),
    );
    if (added != null && mounted) {
      setState(() {
        _errorText = null;
        if (replaceIndex != null) {
          final existing = _draftItems[replaceIndex];
          final preservedGrams = existing.item.grams > 0
              ? existing.item.grams
              : added.grams;
          final next = List<MealDraftItem>.of(_draftItems);
          next[replaceIndex] = MealDraftItem(
            item: MealItem(
              id: existing.item.id,
              mealId: _mealId,
              name: added.name,
              grams: preservedGrams,
              kcal100g: added.kcal100g,
              protein100g: added.protein100g,
              fat100g: added.fat100g,
              carbs100g: added.carbs100g,
              foodId: added.foodId,
              nutritionSource: added.nutritionSource,
              position: replaceIndex,
            ),
            uncertainty: existing.uncertainty,
          );
          _draftItems = next;
        } else {
          _draftItems = [..._draftItems, MealDraftItem(item: added)];
        }
      });
    }
  }

  Future<void> _addOrEditCustom({int? editIndex}) async {
    final existingDraft = editIndex != null ? _draftItems[editIndex] : null;
    final result = await showDialog<MealItem>(
      context: context,
      builder: (_) => CustomItemDialog(
        mealId: _mealId,
        position: existingDraft?.item.position ?? _draftItems.length,
        existing: existingDraft?.item,
      ),
    );
    if (result != null && mounted) {
      setState(() {
        _errorText = null;
        final next = List<MealDraftItem>.of(_draftItems);
        final updated = MealDraftItem(
          item: result,
          uncertainty: existingDraft?.uncertainty,
        );
        if (editIndex != null) {
          next[editIndex] = updated;
        } else {
          next.add(updated);
        }
        _draftItems = next;
      });
    }
  }

  void _removeItem(int index) {
    setState(() {
      final next = List<MealDraftItem>.of(_draftItems)..removeAt(index);
      _draftItems = [
        for (var i = 0; i < next.length; i++)
          MealDraftItem(
            item: MealItem(
              id: next[i].item.id,
              mealId: next[i].item.mealId,
              name: next[i].item.name,
              grams: next[i].item.grams,
              kcal100g: next[i].item.kcal100g,
              protein100g: next[i].item.protein100g,
              fat100g: next[i].item.fat100g,
              carbs100g: next[i].item.carbs100g,
              foodId: next[i].item.foodId,
              nutritionSource: next[i].item.nutritionSource,
              position: i,
            ),
            needsGrams: next[i].needsGrams,
            needsNutritionMatch: next[i].needsNutritionMatch,
            uncertainty: next[i].uncertainty,
          ),
      ];
    });
  }

  Future<void> _saveMeal() async {
    if (_isSaving) {
      return;
    }
    final l10n = context.l10n;
    if (_draftItems.isEmpty) {
      setState(() => _errorText = l10n.mealNeedsItemsError);
      return;
    }
    if (_draftItems.any((d) => d.isIncomplete)) {
      setState(() => _errorText = l10n.mealDraftIncompleteWarning);
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      final now = ref.read(appClockProvider).now().toUtc();
      final selectedDay = ref.read(selectedLocalDayProvider);
      final parsedSelected = LocalDay.parse(selectedDay);
      final eatenUtc =
          _eatenAtUtc ??
          DateTime(
            parsedSelected.year,
            parsedSelected.month,
            parsedSelected.day,
            now.toLocal().hour,
            now.toLocal().minute,
          ).toUtc();

      final rawTitle = _titleController.text.trim();
      final title = rawTitle.isNotEmpty
          ? rawTitle
          : localizedMealCategory(context, _category);

      final record = MealRecord(
        id: _mealId,
        title: title,
        category: _category,
        eatenAtUtc: eatenUtc,
        localDay: _localDay ?? selectedDay,
        source: _source,
        createdAtUtc: _createdAtUtc ?? now,
        updatedAtUtc: now,
        items: _draftItems.map((d) => d.item).toList(growable: false),
      );

      await ref.read(mealRepositoryProvider).saveMeal(record);
      if (mounted) {
        context.pop(true);
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isEdit = widget.mealId != null;
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final kcalFmt = NumberFormat.decimalPatternDigits(
      locale: localeTag,
      decimalDigits: 0,
    );
    final macroFmt = NumberFormat.decimalPatternDigits(
      locale: localeTag,
      decimalDigits: 1,
    );

    final completeItems = _draftItems
        .where((d) => !d.isIncomplete)
        .map((d) => d.item.totals);
    final totals = NutritionCalculator.sumItems(completeItems);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit ? l10n.mealEditorTitleEdit : l10n.mealEditorTitleNew,
        ),
      ),
      body: _loadingExisting
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                if (_source != MealSource.manual || _warnings.isNotEmpty) ...[
                  Card(
                    color: theme.colorScheme.tertiaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.demoEstimateDisclaimer,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: theme.colorScheme.onTertiaryContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          for (final warning in _warnings) ...[
                            const SizedBox(height: 6),
                            Text(
                              '• $warning',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onTertiaryContainer,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: l10n.mealTitleLabel,
                    hintText: l10n.mealTitleHint,
                  ),
                ),
                const SizedBox(height: 16),
                Text(l10n.mealCategoryLabel, style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final cat in MealCategory.values)
                      ChoiceChip(
                        label: Text(localizedMealCategory(context, cat)),
                        selected: _category == cat,
                        onSelected: (_) => setState(() => _category = cat),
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
                          l10n.demoTotalsTitle,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                        ),
                        const SizedBox(height: 6),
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
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: () => _addFromUsda(),
                      icon: const Icon(Icons.search),
                      label: Text(l10n.mealAddFromUsda),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _addOrEditCustom(),
                      icon: const Icon(Icons.edit_note),
                      label: Text(l10n.mealAddCustomItem),
                    ),
                  ],
                ),
                if (_errorText != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _errorText!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                for (var i = 0; i < _draftItems.length; i++) ...[
                  _IngredientCard(
                    draftItem: _draftItems[i],
                    kcalFmt: kcalFmt,
                    macroFmt: macroFmt,
                    onPickUsda: () => _addFromUsda(replaceIndex: i),
                    onEdit: () => _addOrEditCustom(editIndex: i),
                    onDelete: () => _removeItem(i),
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _isSaving ? null : _saveMeal,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.check),
                  label: Text(l10n.mealSaveCta),
                ),
              ],
            ),
    );
  }
}

class _IngredientCard extends StatelessWidget {
  const _IngredientCard({
    required this.draftItem,
    required this.kcalFmt,
    required this.macroFmt,
    required this.onPickUsda,
    required this.onEdit,
    required this.onDelete,
  });

  final MealDraftItem draftItem;
  final NumberFormat kcalFmt;
  final NumberFormat macroFmt;
  final VoidCallback onPickUsda;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final item = draftItem.item;
    final incomplete = draftItem.isIncomplete;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(item.name, style: theme.textTheme.titleMedium),
                ),
                IconButton(
                  onPressed: onEdit,
                  tooltip: l10n.mealEditItemTooltip,
                  icon: const Icon(Icons.edit_outlined),
                ),
                IconButton(
                  onPressed: onDelete,
                  tooltip: l10n.mealDeleteItemTooltip,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            if (!incomplete) ...[
              Text(
                '${l10n.demoGramsValue(macroFmt.format(item.grams))} • '
                '${l10n.demoKcalValue(kcalFmt.format(item.totals.kcal))} • '
                '${l10n.demoMacroSummary(macroFmt.format(item.totals.proteinG), macroFmt.format(item.totals.fatG), macroFmt.format(item.totals.carbsG))}',
                style: theme.textTheme.bodyMedium,
              ),
            ] else ...[
              if (draftItem.needsGrams || item.grams <= 0)
                Text(
                  l10n.mealItemNeedsGrams,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              if (draftItem.needsNutritionMatch)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    l10n.mealItemNeedsNutrition,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (draftItem.needsNutritionMatch)
                    OutlinedButton.icon(
                      onPressed: onPickUsda,
                      icon: const Icon(Icons.search, size: 18),
                      label: Text(l10n.mealItemPickUsda),
                    ),
                  OutlinedButton.icon(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: Text(l10n.mealEditButton),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (draftItem.uncertainty != null)
                  Chip(
                    label: Text(switch (draftItem.uncertainty!) {
                      AiUncertainty.low => l10n.uncertaintyLow,
                      AiUncertainty.medium => l10n.uncertaintyMedium,
                      AiUncertainty.high => l10n.uncertaintyHigh,
                    }),
                    visualDensity: VisualDensity.compact,
                  ),
                Text(
                  l10n.demoSourceLabel(item.nutritionSource),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
