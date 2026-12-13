import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The theme mode of the app: the system one until the user picks another.
///
/// The choice is saved on the device, so the app opens with it next time.
class ThemeCubit extends HydratedCubit<ThemeMode> {
  new() : super(.system);

  static const _modeKey = 'mode';

  /// Switches to the opposite of the [current] brightness on screen.
  void toggle(Brightness current) {
    emit(current == .dark ? .light : .dark);
  }

  @override
  ThemeMode? fromJson(Map<String, dynamic> json) {
    return ThemeMode.values.asNameMap()[json[_modeKey]];
  }

  @override
  Map<String, dynamic> toJson(ThemeMode state) => {_modeKey: state.name};
}
