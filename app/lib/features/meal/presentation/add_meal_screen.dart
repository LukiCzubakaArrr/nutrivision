import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/features/demo/presentation/demo_badge_banner.dart';

/// Central entry point for adding meals: Camera, Gallery, Manual Offline, and 3 Demo presets.
class AddMealScreen extends StatelessWidget {
  const AddMealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.addMealTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const DemoBadgeBanner(),
          const SizedBox(height: 16),
          Text(l10n.addMealSubtitle, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(
                Icons.photo_camera_outlined,
                color: theme.colorScheme.primary,
              ),
              title: Text(l10n.addOptionCameraTitle),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(l10n.addOptionCameraDesc),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                final saved = await context.push<bool>(
                  '${AppRoutes.capture}?mode=camera',
                );
                if (saved == true && context.mounted) {
                  context.pop();
                }
              },
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(
                Icons.photo_library_outlined,
                color: theme.colorScheme.primary,
              ),
              title: Text(l10n.addOptionGalleryTitle),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(l10n.addOptionGalleryDesc),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                final saved = await context.push<bool>(
                  '${AppRoutes.capture}?mode=gallery',
                );
                if (saved == true && context.mounted) {
                  context.pop();
                }
              },
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(
                Icons.edit_note_outlined,
                color: theme.colorScheme.primary,
              ),
              title: Text(l10n.addOptionManualTitle),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(l10n.addOptionManualDesc),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                final saved = await context.push<bool>(AppRoutes.review);
                if (saved == true && context.mounted) {
                  context.pop();
                }
              },
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(
                Icons.science_outlined,
                color: theme.colorScheme.primary,
              ),
              title: Text(l10n.addOptionDemoTitle),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(l10n.addOptionDemoDesc),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(AppRoutes.demo),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.demoNoFakeAnalysisNotice,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
