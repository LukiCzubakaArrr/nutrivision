import 'package:flutter/widgets.dart';
import 'package:nutrivision/l10n/generated/app_localizations.dart';

/// Convenience extension to access generated [AppLocalizations] from [BuildContext].
extension L10nExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
