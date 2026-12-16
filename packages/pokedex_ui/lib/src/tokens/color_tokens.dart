import 'package:material_ui/material_ui.dart';

/// Primitive colors of the Pokédex palette.
///
/// They have no meaning on their own: `AppColors` gives them a role for each
/// theme, and widgets only read the roles.
abstract final class ColorTokens {
  static const pokedexRed = Color(0xFFDC0A2D);
  static const pokedexRedDark = Color(0xFFB00824);
  static const pokedexRedDeep = Color(0xFF8A0A20);
  static const pokedexRedNight = Color(0xFF6B0414);

  static const lensBlue = Color(0xFF29A8E0);
  static const lensBlueDeep = Color(0xFF0A5E9C);
  static const lensGlow = Color(0xFF9BE3FF);

  static const lightRed = Color(0xFFFF3B3B);
  static const lightYellow = Color(0xFFFFD43B);
  static const lightGreen = Color(0xFF3DDC84);

  static const white = Color(0xFFFFFFFF);
  static const white75 = Color(0xBFFFFFFF);
  static const white20 = Color(0x33FFFFFF);
  static const gray50 = Color(0xFFEFEFEF);
  static const gray100 = Color(0xFFE0E0E0);
  static const gray500 = Color(0xFF666666);
  static const gray900 = Color(0xFF212121);
  static const black = Color(0xFF000000);

  static const night50 = Color(0xFFF2F2F2);
  static const night300 = Color(0xFFB3B3B3);
  static const night600 = Color(0xFF3A3A3A);
  static const night700 = Color(0xFF2A2A2A);
  static const night800 = Color(0xFF1E1E1E);
  static const night900 = Color(0xFF121212);
}
