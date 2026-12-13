import 'package:bloc/bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The theme mode of the app: the system one until the user picks another.
class ThemeCubit extends Cubit<ThemeMode> {
  new() : super(.system);

  /// Switches to the opposite of the [current] brightness on screen.
  void toggle(Brightness current) {
    emit(current == .dark ? .light : .dark);
  }
}
