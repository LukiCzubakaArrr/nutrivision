import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/app_preferences_provider.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/features/demo/presentation/demo_badge_banner.dart';
import 'package:nutrivision/features/settings/presentation/goal_form_fields.dart';

/// 2-step onboarding flow (F01): PL/EN selection, manual goals, skip, and Demo Mode.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  late final GoalFormControllers _controllers;
  int _step = 0;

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

  Future<void> _skipTo(String route) async {
    await ref.read(appPreferencesProvider.notifier).completeOnboarding();
    if (mounted) {
      context.go(route);
    }
  }

  Future<void> _saveAndStart() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    await ref
        .read(appPreferencesProvider.notifier)
        .completeOnboarding(
          kcalGoal: _controllers.kcalValue,
          proteinGoalG: _controllers.proteinValue,
          fatGoalG: _controllers.fatValue,
          carbsGoalG: _controllers.carbsValue,
          waterGoalMl: _controllers.waterValue,
          updateGoals: true,
        );
    if (mounted) {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final prefs = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final currentCode = Localizations.localeOf(context).languageCode;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 48,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (_step == 0)
                      _buildStepOne(
                        context,
                        theme,
                        prefs,
                        notifier,
                        currentCode,
                      )
                    else
                      _buildStepTwo(context, theme),
                    const SizedBox(height: 24),
                    if (_step == 0)
                      _buildStepOneActions(context, theme)
                    else
                      _buildStepTwoActions(context, theme),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStepOne(
    BuildContext context,
    ThemeData theme,
    AppPreferences prefs,
    AppPreferencesNotifier notifier,
    String currentCode,
  ) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (prefs.demoBadgeVisible) ...[
          const DemoBadgeBanner(),
          const SizedBox(height: 24),
        ],
        Icon(
          Icons.restaurant_menu_rounded,
          size: 56,
          color: theme.colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Text(
          l10n.onboardingTitle,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Text(
          l10n.onboardingSubtitle,
          style: theme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.onboardingStepInfo,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(l10n.onboardingLanguageLabel, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: [
            ButtonSegment<String>(
              value: 'pl',
              label: Text(l10n.settingsLanguagePolish),
            ),
            ButtonSegment<String>(
              value: 'en',
              label: Text(l10n.settingsLanguageEnglish),
            ),
          ],
          selected: {prefs.locale?.languageCode ?? currentCode},
          onSelectionChanged: (selection) async {
            await notifier.setLocale(Locale(selection.first));
          },
        ),
      ],
    );
  }

  Widget _buildStepTwo(BuildContext context, ThemeData theme) {
    final l10n = context.l10n;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.onboardingGoalsTitle,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(l10n.onboardingGoalsSubtitle, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 20),
          GoalFormFields(controllers: _controllers),
        ],
      ),
    );
  }

  Widget _buildStepOneActions(BuildContext context, ThemeData theme) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton(
          onPressed: () => setState(() => _step = 1),
          child: Text(l10n.onboardingNext),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _skipTo(AppRoutes.demo),
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(l10n.onboardingStartDemo),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => _skipTo(AppRoutes.home),
          child: Text(l10n.onboardingSkip),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.disclaimerNoMedicalAdvice,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildStepTwoActions(BuildContext context, ThemeData theme) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton(
          onPressed: _saveAndStart,
          child: Text(l10n.onboardingSaveStart),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _step = 0),
                child: Text(l10n.onboardingBack),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextButton(
                onPressed: () => _skipTo(AppRoutes.home),
                child: Text(l10n.onboardingSkip),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
