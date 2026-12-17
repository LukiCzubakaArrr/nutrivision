import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/app_preferences_provider.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/features/settings/presentation/goal_form_fields.dart';

/// Settings screen supporting instant PL/EN switch, theme mode, and persisted goals.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  late final GoalFormControllers _controllers;

  @override
  void initState() {
    super.initState();
    final initial = ref.read(appPreferencesProvider).settings;
    _controllers = GoalFormControllers(initial: initial);
  }

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  Future<void> _saveGoals() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    await ref
        .read(appPreferencesProvider.notifier)
        .saveGoals(
          kcalGoal: _controllers.kcalValue,
          proteinGoalG: _controllers.proteinValue,
          fatGoalG: _controllers.fatValue,
          carbsGoalG: _controllers.carbsValue,
          waterGoalMl: _controllers.waterValue,
        );
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.settingsGoalsSaved)));
    }
  }

  Future<void> _confirmResetAll() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsResetConfirmTitle),
        content: Text(l10n.settingsResetConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.mealCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.settingsResetConfirmAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }
    await ref.read(appPreferencesProvider.notifier).resetAllLocalData();
    if (!mounted) {
      return;
    }
    _controllers.kcal.clear();
    _controllers.protein.clear();
    _controllers.fat.clear();
    _controllers.carbs.clear();
    _controllers.water.clear();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.settingsResetDoneMessage)));
    context.go(AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final selectedLang = prefs.locale?.languageCode ?? 'system';

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          Text(
            l10n.settingsLanguageSection,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: [
              ButtonSegment<String>(
                value: 'system',
                label: Text(l10n.settingsLanguageSystem),
              ),
              ButtonSegment<String>(
                value: 'pl',
                label: Text(l10n.settingsLanguagePolish),
              ),
              ButtonSegment<String>(
                value: 'en',
                label: Text(l10n.settingsLanguageEnglish),
              ),
            ],
            selected: {selectedLang},
            onSelectionChanged: (selection) async {
              final value = selection.first;
              if (value == 'system') {
                await notifier.setLocale(null);
              } else {
                await notifier.setLocale(Locale(value));
              }
            },
          ),
          const SizedBox(height: 24),
          Text(l10n.settingsThemeSection, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment<ThemeMode>(
                value: ThemeMode.system,
                label: Text(l10n.settingsThemeSystem),
              ),
              ButtonSegment<ThemeMode>(
                value: ThemeMode.light,
                label: Text(l10n.settingsThemeLight),
              ),
              ButtonSegment<ThemeMode>(
                value: ThemeMode.dark,
                label: Text(l10n.settingsThemeDark),
              ),
            ],
            selected: {prefs.themeMode},
            onSelectionChanged: (selection) async {
              await notifier.setThemeMode(selection.first);
            },
          ),
          const SizedBox(height: 24),
          Text(l10n.settingsGoalsSection, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GoalFormFields(controllers: _controllers),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _saveGoals,
                      child: Text(l10n.settingsSaveGoals),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.settingsTrackingSection,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.monitor_weight_outlined),
                  title: Text(l10n.weightTitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.weight),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.water_drop_outlined),
                  title: Text(l10n.waterTitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.water),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(l10n.settingsDemoSection, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: SwitchListTile(
              title: Text(l10n.settingsDemoSwitchTitle),
              subtitle: Text(l10n.settingsDemoSwitchSubtitle),
              value: prefs.demoBadgeVisible,
              onChanged: notifier.setDemoBadgeVisible,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              title: Text(l10n.settingsAiConsentTitle),
              subtitle: Text(l10n.settingsAiConsentSubtitle),
              value: prefs.settings.aiConsentGranted,
              onChanged: notifier.setAiConsentGranted,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              title: Text(l10n.settingsCrashlyticsConsentTitle),
              subtitle: Text(l10n.settingsCrashlyticsConsentSubtitle),
              value: prefs.settings.crashlyticsConsentGranted,
              onChanged: notifier.setCrashlyticsConsentGranted,
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _confirmResetAll,
            icon: Icon(
              Icons.delete_forever_outlined,
              color: theme.colorScheme.error,
            ),
            label: Text(
              l10n.settingsResetButton,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                l10n.settingsStageNote,
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
