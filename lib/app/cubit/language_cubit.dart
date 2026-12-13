import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The languages the user can pick, besides following the system.
enum AppLanguage {
  system(null),
  english(Locale('en')),
  spanish(Locale('es'));

  new(this.locale);

  /// The locale of the app, or null to follow the system.
  final Locale? locale;
}

/// The language of the app: the system one until the user picks another.
///
/// The choice is saved on the device, so the app opens with it next time.
class LanguageCubit extends HydratedCubit<AppLanguage> {
  new() : super(.system);

  static const _languageKey = 'language';

  void select(AppLanguage language) => emit(language);

  @override
  AppLanguage? fromJson(Map<String, dynamic> json) {
    return AppLanguage.values.asNameMap()[json[_languageKey]];
  }

  @override
  Map<String, dynamic> toJson(AppLanguage state) => {_languageKey: state.name};
}
