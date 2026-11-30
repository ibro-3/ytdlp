import 'package:flutter/widgets.dart';

import '../l10n/app_localizations.dart';

/// Returns the active localization, falling back to English when a widget is
/// pumped without a `MaterialApp` (unit/widget tests and embedded previews).
AppLocalizations l10nOf(BuildContext context) =>
    AppLocalizations.of(context) ?? lookupAppLocalizations(const Locale('en'));
