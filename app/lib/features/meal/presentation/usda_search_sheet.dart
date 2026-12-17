import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/core/nutrition/nutrition_calculator.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:uuid/uuid.dart';

/// Modal bottom sheet for searching the local offline USDA catalog and picking portion grams.
class UsdaSearchSheet extends ConsumerStatefulWidget {
  const UsdaSearchSheet({
    required this.mealId,
    required this.position,
    super.key,
  });

  final String mealId;
  final int position;

  @override
  ConsumerState<UsdaSearchSheet> createState() => _UsdaSearchSheetState();
}

class _UsdaSearchSheetState extends ConsumerState<UsdaSearchSheet> {
  final _searchController = TextEditingController();
  List<FoodCatalogItem> _results = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _runSearch('');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _runSearch(String query) async {
    setState(() => _loading = true);
    final items = await ref
        .read(foodCatalogRepositoryProvider)
        .search(query, limit: 30);
    if (mounted) {
      setState(() {
        _results = items;
        _loading = false;
      });
    }
  }

  Future<void> _selectFood(FoodCatalogItem food) async {
    final lang = Localizations.localeOf(context).languageCode;
    final displayName = lang == 'pl' ? food.namePl : food.nameEn;

    final confirmedGrams = await showDialog<double>(
      context: context,
      builder: (_) =>
          _PortionGramsDialog(title: displayName, provenance: food.provenance),
    );

    if (confirmedGrams != null && mounted) {
      final item = MealItem(
        id: const Uuid().v4(),
        mealId: widget.mealId,
        name: displayName,
        grams: confirmedGrams,
        kcal100g: food.kcal100g,
        protein100g: food.protein100g,
        fat100g: food.fat100g,
        carbs100g: food.carbs100g,
        foodId: food.id,
        nutritionSource: food.provenance,
        position: widget.position,
      );
      Navigator.of(context).pop(item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final lang = locale.languageCode;
    final kcalFmt = NumberFormat.decimalPatternDigits(
      locale: locale.toLanguageTag(),
      decimalDigits: 0,
    );
    final macroFmt = NumberFormat.decimalPatternDigits(
      locale: locale.toLanguageTag(),
      decimalDigits: 1,
    );

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.viewInsetsOf(context).bottom + 16,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.75,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.mealSearchUsdaTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: l10n.mealSearchHint,
                  prefixIcon: const Icon(Icons.search),
                ),
                onChanged: _runSearch,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: _loading
                    ? const Center(child: CircularProgressIndicator())
                    : _results.isEmpty
                    ? Center(child: Text(l10n.mealSearchEmpty))
                    : ListView.separated(
                        itemCount: _results.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final food = _results[index];
                          final primaryName = lang == 'pl'
                              ? food.namePl
                              : food.nameEn;
                          final secondaryName = lang == 'pl'
                              ? food.nameEn
                              : food.namePl;
                          return Card(
                            child: ListTile(
                              title: Text(primaryName),
                              subtitle: Text(
                                '$secondaryName\n'
                                '${kcalFmt.format(food.kcal100g)} kcal • '
                                '${l10n.demoMacroSummary(macroFmt.format(food.protein100g), macroFmt.format(food.fat100g), macroFmt.format(food.carbs100g))} / 100 g',
                              ),
                              isThreeLine: true,
                              trailing: const Icon(Icons.add_circle_outline),
                              onTap: () => _selectFood(food),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PortionGramsDialog extends StatefulWidget {
  const _PortionGramsDialog({required this.title, required this.provenance});

  final String title;
  final String provenance;

  @override
  State<_PortionGramsDialog> createState() => _PortionGramsDialogState();
}

class _PortionGramsDialogState extends State<_PortionGramsDialog> {
  final _formKey = GlobalKey<FormState>();
  final _gramsController = TextEditingController(text: '100');

  @override
  void dispose() {
    _gramsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.provenance,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _gramsController,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(labelText: l10n.mealGramsLabel),
              validator: (value) {
                final parsed = double.tryParse(
                  (value ?? '').trim().replaceAll(',', '.'),
                );
                if (parsed == null ||
                    !parsed.isFinite ||
                    parsed <= 0 ||
                    parsed > NutritionCalculator.maxSingleItemGrams) {
                  return l10n.mealValidationGrams;
                }
                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.mealCancel),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState?.validate() ?? false) {
              final grams = double.parse(
                _gramsController.text.trim().replaceAll(',', '.'),
              );
              Navigator.of(context).pop(grams);
            }
          },
          child: Text(l10n.mealAddItemCta),
        ),
      ],
    );
  }
}
