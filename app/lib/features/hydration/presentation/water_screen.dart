import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/app_preferences_provider.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/features/hydration/data/drift_hydration_repository.dart';
import 'package:nutrivision/features/hydration/domain/water_entry.dart';
import 'package:nutrivision/features/meal/presentation/day_selector_bar.dart';
import 'package:uuid/uuid.dart';

/// Hydration log screen (F13) with quick 150/250/500 ml portions, custom entry, and undo.
class WaterScreen extends ConsumerStatefulWidget {
  const WaterScreen({super.key});

  @override
  ConsumerState<WaterScreen> createState() => _WaterScreenState();
}

class _WaterScreenState extends ConsumerState<WaterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _customController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _customController.dispose();
    super.dispose();
  }

  Future<void> _addWater(int ml) async {
    if (_saving) {
      return;
    }
    setState(() => _saving = true);
    try {
      final nowUtc = ref.read(appClockProvider).now().toUtc();
      final selectedDay = ref.read(selectedLocalDayProvider);
      final parsedSelected = LocalDay.parse(selectedDay);
      final consumedAtUtc = DateTime(
        parsedSelected.year,
        parsedSelected.month,
        parsedSelected.day,
        nowUtc.toLocal().hour,
        nowUtc.toLocal().minute,
      ).toUtc();

      final entry = WaterEntry(
        id: const Uuid().v4(),
        consumedAtUtc: consumedAtUtc,
        localDay: selectedDay,
        ml: ml,
      );
      await ref.read(hydrationRepositoryProvider).addEntry(entry);

      if (mounted) {
        final l10n = context.l10n;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(l10n.waterAddedMessage(ml)),
              action: SnackBarAction(
                label: l10n.waterUndoCta,
                onPressed: () {
                  ref.read(hydrationRepositoryProvider).deleteEntry(entry.id);
                },
              ),
            ),
          );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _submitCustom() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final ml = int.parse(_customController.text.trim());
    _customController.clear();
    await _addWater(ml);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final selectedDay = ref.watch(selectedLocalDayProvider);
    final entriesAsync = ref.watch(waterEntriesForDayProvider(selectedDay));
    final waterGoal = ref.watch(appPreferencesProvider).settings.waterGoalMl;

    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final intFmt = NumberFormat.decimalPatternDigits(
      locale: localeTag,
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.waterTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const DaySelectorBar(),
          const SizedBox(height: 12),
          entriesAsync.when(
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
            data: (entries) {
              final totalMl = entries.fold<int>(0, (sum, e) => sum + e.ml);
              final progress = (waterGoal != null && waterGoal > 0)
                  ? (totalMl / waterGoal).clamp(0.0, 1.0)
                  : 0.0;
              final totalLabel = waterGoal != null
                  ? l10n.dashboardWaterProgress(
                      intFmt.format(totalMl),
                      intFmt.format(waterGoal),
                    )
                  : l10n.dashboardWaterValue(intFmt.format(totalMl));

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            totalLabel,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (waterGoal != null) ...[
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: progress,
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.waterQuickAddLabel,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final amount in const [150, 250, 500])
                        FilledButton.tonalIcon(
                          onPressed: _saving ? null : () => _addWater(amount),
                          icon: const Icon(Icons.water_drop_outlined),
                          label: Text(l10n.waterQuickAmount(amount)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextFormField(
                              controller: _customController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: l10n.waterCustomLabel,
                              ),
                              validator: (v) {
                                final parsed = int.tryParse((v ?? '').trim());
                                if (parsed == null ||
                                    parsed <= 0 ||
                                    parsed >
                                        DriftHydrationRepository
                                            .maxSinglePortionMl) {
                                  return l10n.waterValidationMl;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                            FilledButton(
                              onPressed: _saving ? null : _submitCustom,
                              child: Text(l10n.waterAddCta),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    l10n.waterHistoryHeader,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (entries.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(l10n.waterEmpty),
                      ),
                    )
                  else
                    for (final entry in entries) ...[
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.water_drop_outlined),
                          title: Text(
                            l10n.dashboardWaterValue(intFmt.format(entry.ml)),
                          ),
                          subtitle: Text(
                            DateFormat.Hm(localeTag)
                                .format(entry.consumedAtUtc.toLocal()),
                          ),
                          trailing: IconButton(
                            onPressed: () => ref
                                .read(hydrationRepositoryProvider)
                                .deleteEntry(entry.id),
                            tooltip: l10n.waterDeleteTooltip,
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ),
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
