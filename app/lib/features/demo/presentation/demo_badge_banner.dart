import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';

/// Explicit visual badge identifying Demo Mode so sample data is never mistaken for live AI.
class DemoBadgeBanner extends StatelessWidget {
  const DemoBadgeBanner({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = context.l10n;

    return Semantics(
      label: l10n.demoBadge,
      child: Material(
        color: colors.tertiaryContainer,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(
                  Icons.science_outlined,
                  size: 20,
                  color: colors.onTertiaryContainer,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.demoBadge,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colors.onTertiaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (onTap != null)
                  Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: colors.onTertiaryContainer,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
