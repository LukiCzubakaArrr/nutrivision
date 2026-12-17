import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';

/// Shared date navigation bar used by Dashboard (F02) and Diary (F10).
class DaySelectorBar extends ConsumerWidget {
  const DaySelectorBar({super.key});

  Future<void> _pickDate(
    BuildContext context,
    WidgetRef ref,
    String currentDay,
  ) async {
    final initialDate = LocalDay.parse(currentDay);
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      ref
          .read(selectedLocalDayProvider.notifier)
          .setDay(LocalDay.fromDateTime(picked));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final selectedDay = ref.watch(selectedLocalDayProvider);
    final notifier = ref.read(selectedLocalDayProvider.notifier);
    final todayDay = LocalDay.fromDateTime(ref.watch(appClockProvider).now());

    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final parsed = LocalDay.parse(selectedDay);
    final formattedDate = DateFormat.yMMMd(localeTag).format(parsed);
    final label = selectedDay == todayDay
        ? '${l10n.dayTodayLabel} • $formattedDate'
        : formattedDate;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            IconButton(
              onPressed: () => notifier.shiftDays(-1),
              tooltip: l10n.dayPreviousTooltip,
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: InkWell(
                onTap: () => _pickDate(context, ref, selectedDay),
                borderRadius: BorderRadius.circular(12),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.calendar_today_outlined, size: 18),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            label,
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.w600),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: () => notifier.shiftDays(1),
              tooltip: l10n.dayNextTooltip,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}
