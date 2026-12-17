import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';

/// Holds text controllers and validation for manual daily nutrition/water goals.
final class GoalFormControllers {
  GoalFormControllers({AppSettings? initial})
    : kcal = TextEditingController(
        text: initial?.kcalGoal != null
            ? initial!.kcalGoal!.toStringAsFixed(0)
            : '',
      ),
      protein = TextEditingController(
        text: initial?.proteinGoalG != null
            ? initial!.proteinGoalG!.toStringAsFixed(1)
            : '',
      ),
      fat = TextEditingController(
        text: initial?.fatGoalG != null
            ? initial!.fatGoalG!.toStringAsFixed(1)
            : '',
      ),
      carbs = TextEditingController(
        text: initial?.carbsGoalG != null
            ? initial!.carbsGoalG!.toStringAsFixed(1)
            : '',
      ),
      water = TextEditingController(
        text: initial?.waterGoalMl != null
            ? initial!.waterGoalMl!.toString()
            : '',
      );

  final TextEditingController kcal;
  final TextEditingController protein;
  final TextEditingController fat;
  final TextEditingController carbs;
  final TextEditingController water;

  void dispose() {
    kcal.dispose();
    protein.dispose();
    fat.dispose();
    carbs.dispose();
    water.dispose();
  }

  /// Parses an optional positive double (accepting comma or dot decimal separator).
  static double? parseOptionalPositiveDouble(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) {
      return null;
    }
    final parsed = double.tryParse(normalized);
    if (parsed == null || !parsed.isFinite || parsed <= 0) {
      return double.nan;
    }
    return parsed;
  }

  /// Parses an optional positive integer (for ml). Returns -1 on invalid input.
  static int? parseOptionalPositiveInt(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    final parsed = int.tryParse(trimmed);
    if (parsed == null || parsed <= 0) {
      return -1;
    }
    return parsed;
  }

  double? get kcalValue => _validDouble(kcal.text);
  double? get proteinValue => _validDouble(protein.text);
  double? get fatValue => _validDouble(fat.text);
  double? get carbsValue => _validDouble(carbs.text);
  int? get waterValue {
    final v = parseOptionalPositiveInt(water.text);
    return (v != null && v < 0) ? null : v;
  }

  static double? _validDouble(String text) {
    final v = parseOptionalPositiveDouble(text);
    return (v != null && v.isNaN) ? null : v;
  }
}

/// Shared accessible goal form fields used in both Onboarding (F01) and Settings.
class GoalFormFields extends StatelessWidget {
  const GoalFormFields({required this.controllers, super.key});

  final GoalFormControllers controllers;

  String? _validatePositiveDouble(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    final parsed = GoalFormControllers.parseOptionalPositiveDouble(value);
    if (parsed == null || parsed.isNaN) {
      return context.l10n.goalPositiveError;
    }
    return null;
  }

  String? _validatePositiveInt(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    final parsed = GoalFormControllers.parseOptionalPositiveInt(value);
    if (parsed == null || parsed < 0) {
      return context.l10n.goalPositiveError;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: controllers.kcal,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: l10n.goalKcalLabel),
          validator: (v) => _validatePositiveDouble(context, v),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: controllers.protein,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: l10n.goalProteinLabel),
          validator: (v) => _validatePositiveDouble(context, v),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: controllers.fat,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: l10n.goalFatLabel),
          validator: (v) => _validatePositiveDouble(context, v),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: controllers.carbs,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: l10n.goalCarbsLabel),
          validator: (v) => _validatePositiveDouble(context, v),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: controllers.water,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: l10n.goalWaterLabel),
          validator: (v) => _validatePositiveInt(context, v),
        ),
      ],
    );
  }
}
