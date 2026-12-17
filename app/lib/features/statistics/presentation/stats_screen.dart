import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/features/statistics/domain/statistics_aggregator.dart';

/// 7 and 30 day statistics screen (F11) with accessible chart summaries.
class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final statsAsync = ref.watch(windowStatsProvider(_days));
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
      appBar: AppBar(title: Text(l10n.statsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          SegmentedButton<int>(
            segments: [
              ButtonSegment<int>(value: 7, label: Text(l10n.statsWindow7Days)),
              ButtonSegment<int>(
                value: 30,
                label: Text(l10n.statsWindow30Days),
              ),
            ],
            selected: {_days},
            onSelectionChanged: (sel) => setState(() => _days = sel.first),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              OutlinedButton.icon(
                onPressed: () => context.push(AppRoutes.water),
                icon: const Icon(Icons.water_drop_outlined),
                label: Text(l10n.statsOpenWater),
              ),
              OutlinedButton.icon(
                onPressed: () => context.push(AppRoutes.weight),
                icon: const Icon(Icons.monitor_weight_outlined),
                label: Text(l10n.statsOpenWeight),
              ),
            ],
          ),
          const SizedBox(height: 16),
          statsAsync.when(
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
            data: (summary) {
              if (summary.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      l10n.statsEmpty(_days),
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _AveragesCard(
                    summary: summary,
                    kcalFmt: kcalFmt,
                    macroFmt: macroFmt,
                  ),
                  const SizedBox(height: 16),
                  if (summary.daysWithMeals > 0) ...[
                    _CaloriesChartCard(summary: summary, kcalFmt: kcalFmt),
                    const SizedBox(height: 16),
                  ],
                  _WaterChartCard(summary: summary, kcalFmt: kcalFmt),
                  const SizedBox(height: 16),
                  _WeightChartCard(summary: summary, macroFmt: macroFmt),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AveragesCard extends StatelessWidget {
  const _AveragesCard({
    required this.summary,
    required this.kcalFmt,
    required this.macroFmt,
  });

  final WindowStatsSummary summary;
  final NumberFormat kcalFmt;
  final NumberFormat macroFmt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.statsAveragesTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(l10n.statsDaysWithMeals(summary.daysWithMeals, summary.days)),
            if (summary.avgKcal != null) ...[
              const SizedBox(height: 6),
              Text(
                l10n.statsAvgKcal(kcalFmt.format(summary.avgKcal)),
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.statsAvgMacros(
                  macroFmt.format(summary.avgProteinG ?? 0),
                  macroFmt.format(summary.avgFatG ?? 0),
                  macroFmt.format(summary.avgCarbsG ?? 0),
                ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              summary.avgWaterMl != null
                  ? l10n.statsAvgWater(
                      summary.daysWithWater,
                      kcalFmt.format(summary.avgWaterMl),
                    )
                  : l10n.statsNoWaterData,
            ),
            const SizedBox(height: 4),
            Text(
              summary.latestWeightKg != null
                  ? l10n.weightLatestLabel(
                      macroFmt.format(summary.latestWeightKg),
                    )
                  : l10n.statsNoWeightData,
            ),
          ],
        ),
      ),
    );
  }
}

class _CaloriesChartCard extends StatelessWidget {
  const _CaloriesChartCard({required this.summary, required this.kcalFmt});

  final WindowStatsSummary summary;
  final NumberFormat kcalFmt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.statsCaloriesChartTitle,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 12),
            Semantics(
              label:
                  '${l10n.statsCaloriesChartTitle}. '
                  '${l10n.statsAvgKcal(kcalFmt.format(summary.avgKcal ?? 0))}',
              child: SizedBox(
                height: 180,
                child: BarChart(
                  BarChartData(
                    borderData: FlBorderData(show: false),
                    gridData: const FlGridData(show: true),
                    titlesData: const FlTitlesData(
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    barGroups: [
                      for (var i = 0; i < summary.points.length; i++)
                        BarChartGroupData(
                          x: i,
                          barRods: [
                            BarChartRodData(
                              toY: summary.points[i].nutrition?.kcal ?? 0,
                              width: summary.days <= 7 ? 18 : 6,
                              color: summary.points[i].nutrition != null
                                  ? colors.primary
                                  : colors.outlineVariant.withValues(
                                      alpha: 0.25,
                                    ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WaterChartCard extends StatelessWidget {
  const _WaterChartCard({required this.summary, required this.kcalFmt});

  final WindowStatsSummary summary;
  final NumberFormat kcalFmt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.statsWaterChartTitle, style: theme.textTheme.titleSmall),
            const SizedBox(height: 12),
            if (summary.daysWithWater == 0)
              Text(l10n.statsNoWaterData)
            else
              Semantics(
                label: l10n.statsAvgWater(
                  summary.daysWithWater,
                  kcalFmt.format(summary.avgWaterMl ?? 0),
                ),
                child: SizedBox(
                  height: 160,
                  child: BarChart(
                    BarChartData(
                      borderData: FlBorderData(show: false),
                      gridData: const FlGridData(show: true),
                      titlesData: const FlTitlesData(
                        topTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      barGroups: [
                        for (var i = 0; i < summary.points.length; i++)
                          BarChartGroupData(
                            x: i,
                            barRods: [
                              BarChartRodData(
                                toY: summary.points[i].waterMl?.toDouble() ?? 0,
                                width: summary.days <= 7 ? 18 : 6,
                                color: summary.points[i].waterMl != null
                                    ? colors.secondary
                                    : colors.outlineVariant.withValues(
                                        alpha: 0.25,
                                      ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _WeightChartCard extends StatelessWidget {
  const _WeightChartCard({required this.summary, required this.macroFmt});

  final WindowStatsSummary summary;
  final NumberFormat macroFmt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final spots = <FlSpot>[];
    for (var i = 0; i < summary.points.length; i++) {
      final w = summary.points[i].weightKg;
      if (w != null) {
        spots.add(FlSpot(i.toDouble(), w));
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.statsWeightChartTitle, style: theme.textTheme.titleSmall),
            const SizedBox(height: 12),
            if (spots.isEmpty)
              Text(l10n.statsNoWeightData)
            else
              Semantics(
                label: l10n.weightLatestLabel(
                  macroFmt.format(summary.latestWeightKg ?? spots.last.y),
                ),
                child: SizedBox(
                  height: 160,
                  child: LineChart(
                    LineChartData(
                      borderData: FlBorderData(show: false),
                      gridData: const FlGridData(show: true),
                      titlesData: const FlTitlesData(
                        topTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: false,
                          color: theme.colorScheme.tertiary,
                          barWidth: 3,
                          dotData: const FlDotData(show: true),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
