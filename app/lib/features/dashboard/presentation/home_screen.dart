import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/app_preferences_provider.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/core/nutrition/nutrition_calculator.dart';
import 'package:nutrivision/features/demo/presentation/demo_badge_banner.dart';
import 'package:nutrivision/features/hydration/domain/water_entry.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/meal/presentation/day_selector_bar.dart';
import 'package:nutrivision/features/meal/presentation/meal_localization.dart';
import 'package:uuid/uuid.dart';

/// Daily nutrition dashboard (F02) with calorie ring, macro bars, meals, and water summary.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final selectedDay = ref.watch(selectedLocalDayProvider);
    final mealsAsync = ref.watch(mealsForDayProvider(selectedDay));
    final waterAsync = ref.watch(waterTotalForDayProvider(selectedDay));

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
      appBar: AppBar(title: Text(l10n.homeTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          if (prefs.demoBadgeVisible) ...[
            DemoBadgeBanner(onTap: () => context.push(AppRoutes.demo)),
            const SizedBox(height: 12),
          ],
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
              final dayTotals = NutritionCalculator.sumItems(
                meals.map((m) => m.totals),
              );
              final remaining = NutritionCalculator.remainingKcal(
                goalKcal: prefs.settings.kcalGoal,
                consumedKcal: dayTotals.kcal,
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _CalorieSummaryCard(
                    consumedKcal: dayTotals.kcal,
                    goalKcal: prefs.settings.kcalGoal,
                    remainingKcal: remaining,
                    kcalFmt: kcalFmt,
                  ),
                  const SizedBox(height: 12),
                  _MacroBarsCard(
                    totals: dayTotals,
                    proteinGoalG: prefs.settings.proteinGoalG,
                    fatGoalG: prefs.settings.fatGoalG,
                    carbsGoalG: prefs.settings.carbsGoalG,
                    macroFmt: macroFmt,
                  ),
                  const SizedBox(height: 12),
                  _WaterSummaryCard(
                    waterAsync: waterAsync,
                    waterGoalMl: prefs.settings.waterGoalMl,
                    kcalFmt: kcalFmt,
                    onOpenWater: () => context.push(AppRoutes.water),
                    onQuickAdd250: () async {
                      final nowUtc = ref.read(appClockProvider).now().toUtc();
                      final parsedSelected = LocalDay.parse(selectedDay);
                      final consumedUtc = DateTime(
                        parsedSelected.year,
                        parsedSelected.month,
                        parsedSelected.day,
                        nowUtc.toLocal().hour,
                        nowUtc.toLocal().minute,
                      ).toUtc();
                      await ref
                          .read(hydrationRepositoryProvider)
                          .addEntry(
                            WaterEntry(
                              id: const Uuid().v4(),
                              consumedAtUtc: consumedUtc,
                              localDay: selectedDay,
                              ml: 250,
                            ),
                          );
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.dashboardMealsHeader,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => context.push(AppRoutes.add),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.homeGoToAdd),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (meals.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.dashboardNoMeals,
                              style: theme.textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                FilledButton.icon(
                                  onPressed: () =>
                                      context.push(AppRoutes.review),
                                  icon: const Icon(Icons.edit_note),
                                  label: Text(l10n.addOptionManualTitle),
                                ),
                                OutlinedButton.icon(
                                  onPressed: () => context.push(AppRoutes.demo),
                                  icon: const Icon(Icons.science_outlined),
                                  label: Text(l10n.homeOpenDemo),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    for (final meal in meals) ...[
                      _MealSummaryTile(
                        meal: meal,
                        kcalFmt: kcalFmt,
                        macroFmt: macroFmt,
                        onTap: () =>
                            context.push('${AppRoutes.meal}/${meal.id}'),
                      ),
                      const SizedBox(height: 8),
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

class _CalorieSummaryCard extends StatelessWidget {
  const _CalorieSummaryCard({
    required this.consumedKcal,
    required this.goalKcal,
    required this.remainingKcal,
    required this.kcalFmt,
  });

  final double consumedKcal;
  final double? goalKcal;
  final double? remainingKcal;
  final NumberFormat kcalFmt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final progress = (goalKcal != null && goalKcal! > 0)
        ? (consumedKcal / goalKcal!).clamp(0.0, 1.0)
        : 0.0;
    final isExceeded = remainingKcal != null && remainingKcal! < 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Semantics(
              label:
                  '${l10n.dashboardConsumedLabel}: ${l10n.demoKcalValue(kcalFmt.format(consumedKcal))}',
              child: SizedBox(
                width: 96,
                height: 96,
                child: CustomPaint(
                  painter: _CalorieRingPainter(
                    progress: progress,
                    trackColor: colors.surfaceContainerHighest,
                    progressColor: isExceeded ? colors.error : colors.primary,
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              kcalFmt.format(consumedKcal),
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text('kcal', style: theme.textTheme.labelSmall),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.dashboardConsumedLabel,
                    style: theme.textTheme.labelLarge,
                  ),
                  Text(
                    l10n.demoKcalValue(kcalFmt.format(consumedKcal)),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (goalKcal == null)
                    Text(l10n.homeNoGoalSet, style: theme.textTheme.bodyMedium)
                  else ...[
                    Text(
                      l10n.dashboardGoalLabel(kcalFmt.format(goalKcal)),
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isExceeded
                          ? '${l10n.dashboardExceededLabel}: ${l10n.demoKcalValue(kcalFmt.format(remainingKcal))}'
                          : '${l10n.dashboardRemainingLabel}: ${l10n.demoKcalValue(kcalFmt.format(remainingKcal))}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isExceeded ? colors.error : colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CalorieRingPainter extends CustomPainter {
  const _CalorieRingPainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
  });

  final double progress;
  final Color trackColor;
  final Color progressColor;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 10.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (progress > 0) {
      final progressPaint = Paint()
        ..color = progressColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CalorieRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.progressColor != progressColor;
  }
}

class _MacroBarsCard extends StatelessWidget {
  const _MacroBarsCard({
    required this.totals,
    required this.proteinGoalG,
    required this.fatGoalG,
    required this.carbsGoalG,
    required this.macroFmt,
  });

  final NutritionTotals totals;
  final double? proteinGoalG;
  final double? fatGoalG;
  final double? carbsGoalG;
  final NumberFormat macroFmt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _MacroRow(
              label: l10n.dashboardProteinLabel,
              value: totals.proteinG,
              goal: proteinGoalG,
              macroFmt: macroFmt,
            ),
            const SizedBox(height: 12),
            _MacroRow(
              label: l10n.dashboardFatLabel,
              value: totals.fatG,
              goal: fatGoalG,
              macroFmt: macroFmt,
            ),
            const SizedBox(height: 12),
            _MacroRow(
              label: l10n.dashboardCarbsLabel,
              value: totals.carbsG,
              goal: carbsGoalG,
              macroFmt: macroFmt,
            ),
          ],
        ),
      ),
    );
  }
}

class _MacroRow extends StatelessWidget {
  const _MacroRow({
    required this.label,
    required this.value,
    required this.goal,
    required this.macroFmt,
  });

  final String label;
  final double value;
  final double? goal;
  final NumberFormat macroFmt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final progress = (goal != null && goal! > 0)
        ? (value / goal!).clamp(0.0, 1.0)
        : 0.0;
    final valueText = goal != null
        ? l10n.dashboardMacroProgress(
            macroFmt.format(value),
            macroFmt.format(goal),
          )
        : l10n.dashboardMacroValue(macroFmt.format(value));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                valueText,
                textAlign: TextAlign.end,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: goal != null ? progress : 0,
          borderRadius: BorderRadius.circular(8),
          minHeight: 8,
        ),
      ],
    );
  }
}

class _WaterSummaryCard extends StatelessWidget {
  const _WaterSummaryCard({
    required this.waterAsync,
    required this.waterGoalMl,
    required this.kcalFmt,
    required this.onOpenWater,
    required this.onQuickAdd250,
  });

  final AsyncValue<int> waterAsync;
  final int? waterGoalMl;
  final NumberFormat kcalFmt;
  final VoidCallback onOpenWater;
  final VoidCallback onQuickAdd250;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final ml = waterAsync.value ?? 0;
    final text = waterGoalMl != null
        ? l10n.dashboardWaterProgress(
            kcalFmt.format(ml),
            kcalFmt.format(waterGoalMl),
          )
        : l10n.dashboardWaterValue(kcalFmt.format(ml));

    return Card(
      child: InkWell(
        onTap: onOpenWater,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.water_drop_outlined, color: theme.colorScheme.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.dashboardWaterTitle,
                      style: theme.textTheme.titleSmall,
                    ),
                    Text(
                      text,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      l10n.dashboardWaterStageNote,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: onQuickAdd250,
                child: Text(l10n.waterQuickAmount(250)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MealSummaryTile extends StatelessWidget {
  const _MealSummaryTile({
    required this.meal,
    required this.kcalFmt,
    required this.macroFmt,
    required this.onTap,
  });

  final MealRecord meal;
  final NumberFormat kcalFmt;
  final NumberFormat macroFmt;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final totals = meal.totals;

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(meal.title),
        subtitle: Text(
          '${localizedMealCategory(context, meal.category)} • '
          '${l10n.mealItemsCount(meal.items.length)}\n'
          '${l10n.demoMacroSummary(macroFmt.format(totals.proteinG), macroFmt.format(totals.fatG), macroFmt.format(totals.carbsG))}',
        ),
        isThreeLine: true,
        trailing: Text(
          l10n.demoKcalValue(kcalFmt.format(totals.kcal)),
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        onTap: onTap,
      ),
    );
  }
}
