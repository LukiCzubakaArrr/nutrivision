import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/core/nutrition/nutrition_calculator.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:uuid/uuid.dart';

/// Dialog for creating or editing a meal ingredient with explicit 100 g nutrition values.
class CustomItemDialog extends StatefulWidget {
  const CustomItemDialog({
    required this.mealId,
    required this.position,
    this.existing,
    super.key,
  });

  final String mealId;
  final int position;
  final MealItem? existing;

  @override
  State<CustomItemDialog> createState() => _CustomItemDialogState();
}

class _CustomItemDialogState extends State<CustomItemDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _gramsController;
  late final TextEditingController _kcalController;
  late final TextEditingController _proteinController;
  late final TextEditingController _fatController;
  late final TextEditingController _carbsController;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameController = TextEditingController(text: e?.name ?? '');
    _gramsController = TextEditingController(
      text: e != null ? e.grams.toString() : '',
    );
    _kcalController = TextEditingController(
      text: e != null ? e.kcal100g.toString() : '',
    );
    _proteinController = TextEditingController(
      text: e != null ? e.protein100g.toString() : '',
    );
    _fatController = TextEditingController(
      text: e != null ? e.fat100g.toString() : '',
    );
    _carbsController = TextEditingController(
      text: e != null ? e.carbs100g.toString() : '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _gramsController.dispose();
    _kcalController.dispose();
    _proteinController.dispose();
    _fatController.dispose();
    _carbsController.dispose();
    super.dispose();
  }

  double? _parseNumber(String raw) {
    return double.tryParse(raw.trim().replaceAll(',', '.'));
  }

  String? _validateNonNegative(BuildContext context, String? value) {
    final l10n = context.l10n;
    if (value == null || value.trim().isEmpty) {
      return l10n.mealValidationRequired;
    }
    final parsed = _parseNumber(value);
    if (parsed == null || !parsed.isFinite || parsed < 0) {
      return l10n.mealValidationNonNegative;
    }
    return null;
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final existing = widget.existing;
    final item = MealItem(
      id: existing?.id ?? const Uuid().v4(),
      mealId: widget.mealId,
      name: _nameController.text.trim(),
      grams: _parseNumber(_gramsController.text)!,
      kcal100g: _parseNumber(_kcalController.text)!,
      protein100g: _parseNumber(_proteinController.text)!,
      fat100g: _parseNumber(_fatController.text)!,
      carbs100g: _parseNumber(_carbsController.text)!,
      foodId: existing?.foodId,
      nutritionSource: existing?.nutritionSource ?? 'Custom (manual)',
      position: existing?.position ?? widget.position,
    );
    Navigator.of(context).pop(item);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isEdit = widget.existing != null;

    return AlertDialog(
      title: Text(isEdit ? l10n.mealEditItemTooltip : l10n.mealCustomTitle),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: l10n.mealItemNameLabel),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.mealValidationRequired
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _gramsController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(labelText: l10n.mealGramsLabel),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return l10n.mealValidationRequired;
                  }
                  final parsed = _parseNumber(v);
                  if (parsed == null ||
                      !parsed.isFinite ||
                      parsed <= 0 ||
                      parsed > NutritionCalculator.maxSingleItemGrams) {
                    return l10n.mealValidationGrams;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _kcalController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(labelText: l10n.mealKcal100gLabel),
                validator: (v) => _validateNonNegative(context, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _proteinController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.mealProtein100gLabel,
                ),
                validator: (v) => _validateNonNegative(context, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _fatController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(labelText: l10n.mealFat100gLabel),
                validator: (v) => _validateNonNegative(context, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _carbsController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(labelText: l10n.mealCarbs100gLabel),
                validator: (v) => _validateNonNegative(context, v),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.mealCancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(isEdit ? l10n.mealUpdateItemCta : l10n.mealAddItemCta),
        ),
      ],
    );
  }
}
