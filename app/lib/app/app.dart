import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/app_preferences_provider.dart';
import 'package:nutrivision/app/router/app_router.dart';
import 'package:nutrivision/app/theme/app_theme.dart';
import 'package:nutrivision/l10n/generated/app_localizations.dart';

/// Root Material 3 application widget wired to Riverpod and GoRouter.
class NutriVisionApp extends ConsumerWidget {
  const NutriVisionApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final prefs = ref.watch(appPreferencesProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: prefs.themeMode,
      locale: prefs.locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}
