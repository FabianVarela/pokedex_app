import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/l10n/gen/app_localizations.dart';

export 'package:pokedex_app/l10n/gen/app_localizations.dart';

/// The delegates of the app: its own strings and the ones of `material_ui`.
///
/// The generated `AppLocalizations.localizationsDelegates` brings the
/// Material strings of `flutter_localizations`, a different type from the
/// `MaterialLocalizations` that `material_ui` widgets look up, so they would
/// only work in English.
const appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
