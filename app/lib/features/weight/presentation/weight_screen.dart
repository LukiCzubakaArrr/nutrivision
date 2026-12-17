import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/features/weight/data/drift_weight_repository.dart';
import 'package:nutrivision/features/weight/domain/weight_entry.dart';
import 'package:uuid/uuid.dart';

/// Body weight log & trend screen (F12); missing days are omitted, never plotted as 0.
class WeightScreen extends ConsumerWidget {
  const WeightScreen({super.key});

  Future<void> _openEditor(
    BuildContext context,
    WidgetRef ref, {
    WeightEntry? existing,
  }) async {
    final result = await showDialog<WeightEntry>(
      context: context,
      builder: (_) => _WeightEntryDialog(
        existing: existing,
        now: ref.read(appClockProvider).now(),
      ),
    );
    if (result != null) {
      await ref.read(weightRepositoryProvider).saveEntry(result);
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    WeightEntry entry,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.weightDeleteConfirmTitle),
        content: Text(l10n.weightDeleteConfirmBody),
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
    if (confirmed == true) {
      await ref.read(weightRepositoryProvider).deleteEntry(entry.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final entriesAsync = ref.watch(weightEntriesProvider);
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final kgFmt = NumberFormat.decimalPatternDigits(
      locale: localeTag,
      decimalDigits: 1,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.weightTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openEditor(context, ref),
        tooltip: l10n.weightAddTitle,
        child: const Icon(Icons.add),
      ),
      body: entriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(child: Text(l10n.loadErrorGeneric)),
        data: (entries) {
          if (entries.isEmpty) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.weightEmpty,
                          style: theme.textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () => _openEditor(context, ref),
                          icon: const Icon(Icons.add),
                          label: Text(l10n.weightAddTitle),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          final latest = entries.first;
          final chronological = entries.reversed.toList(growable: false);
          final spots = [
            for (var i = 0; i < chronological.length; i++)
              FlSpot(i.toDouble(), chronological[i].kg),
          ];

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.weightLatestLabel(kgFmt.format(latest.kg)),
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.weightTrendChartLabel,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (spots.length >= 2) ...[
                        const SizedBox(height: 16),
                        Semantics(
                          label:
                              '${l10n.weightTrendChartLabel}. ${l10n.weightLatestLabel(kgFmt.format(latest.kg))}',
                          child: SizedBox(
                            height: 180,
                            child: LineChart(
                              LineChartData(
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
                                borderData: FlBorderData(show: false),
                                lineBarsData: [
                                  LineChartBarData(
                                    spots: spots,
                                    isCurved: false,
                                    color: theme.colorScheme.primary,
                                    barWidth: 3,
                                    dotData: const FlDotData(show: true),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              for (final entry in entries) ...[
                Card(
                  child: ListTile(
                    title: Text('${kgFmt.format(entry.kg)} kg'),
                    subtitle: Text(
                      DateFormat.yMMMd(localeTag)
                          .format(LocalDay.parse(entry.localDay)),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () =>
                              _openEditor(context, ref, existing: entry),
                          tooltip: l10n.mealEditButton,
                          icon: const Icon(Icons.edit_outlined),
                        ),
                        IconButton(
                          onPressed: () => _confirmDelete(context, ref, entry),
                          tooltip: l10n.mealDeleteButton,
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _WeightEntryDialog extends StatefulWidget {
  const _WeightEntryDialog({required this.now, this.existing});

  final DateTime now;
  final WeightEntry? existing;

  @override
  State<_WeightEntryDialog> createState() => _WeightEntryDialogState();
}

class _WeightEntryDialogState extends State<_WeightEntryDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _kgController;
  late String _localDay;

  @override
  void initState() {
    super.initState();
    _kgController = TextEditingController(
      text: widget.existing != null ? widget.existing!.kg.toString() : '',
    );
    _localDay = widget.existing?.localDay ?? LocalDay.fromDateTime(widget.now);
  }

  @override
  void dispose() {
    _kgController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: LocalDay.parse(_localDay),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) {
      setState(() => _localDay = LocalDay.fromDateTime(picked));
    }
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final kg = double.parse(_kgController.text.trim().replaceAll(',', '.'));
    final parsedDay = LocalDay.parse(_localDay);
    final measuredAtUtc =
        widget.existing?.measuredAtUtc ??
        DateTime(
          parsedDay.year,
          parsedDay.month,
          parsedDay.day,
          widget.now.toLocal().hour,
          widget.now.toLocal().minute,
        ).toUtc();

    Navigator.of(context).pop(
      WeightEntry(
        id: widget.existing?.id ?? const Uuid().v4(),
        measuredAtUtc: measuredAtUtc,
        localDay: _localDay,
        kg: kg,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final isEdit = widget.existing != null;

    return AlertDialog(
      title: Text(isEdit ? l10n.weightEditTitle : l10n.weightAddTitle),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _kgController,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(labelText: l10n.weightKgLabel),
              validator: (v) {
                final parsed = double.tryParse(
                  (v ?? '').trim().replaceAll(',', '.'),
                );
                if (parsed == null ||
                    !parsed.isFinite ||
                    parsed <= 0 ||
                    parsed > DriftWeightRepository.maxWeightKg) {
                  return l10n.weightValidationKg;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today_outlined),
              label: Text(
                '${l10n.weightDateLabel}: '
                '${DateFormat.yMMMd(localeTag).format(LocalDay.parse(_localDay))}',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.mealCancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.weightSaveCta)),
      ],
    );
  }
}
