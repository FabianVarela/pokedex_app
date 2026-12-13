import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/tokens/color_tokens.dart';

/// The roles of the colors, beyond what [ColorScheme] names.
class const AppColors({
  /// The Pokédex red of headers and highlights.
  required final Color brand,

  /// Content on top of [brand].
  required final Color onBrand,

  /// Behind everything.
  required final Color background,

  /// Cards and panels.
  required final Color surface,

  /// The band of the cards and other muted areas.
  required final Color surfaceVariant,
  required final Color textPrimary,
  required final Color textSecondary,

  /// Borders and dividers.
  required final Color outline,
}) extends ThemeExtension<AppColors> {
  static const light = AppColors(
    brand: ColorTokens.pokedexRed,
    onBrand: ColorTokens.white,
    background: ColorTokens.gray50,
    surface: ColorTokens.white,
    surfaceVariant: ColorTokens.gray50,
    textPrimary: ColorTokens.gray900,
    textSecondary: ColorTokens.gray500,
    outline: ColorTokens.gray100,
  );

  static const dark = AppColors(
    brand: ColorTokens.pokedexRedDark,
    onBrand: ColorTokens.white,
    background: ColorTokens.night900,
    surface: ColorTokens.night800,
    surfaceVariant: ColorTokens.night700,
    textPrimary: ColorTokens.night50,
    textSecondary: ColorTokens.night300,
    outline: ColorTokens.night600,
  );

  @override
  AppColors copyWith({
    Color? brand,
    Color? onBrand,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? textPrimary,
    Color? textSecondary,
    Color? outline,
  }) {
    return AppColors(
      brand: brand ?? this.brand,
      onBrand: onBrand ?? this.onBrand,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      outline: outline ?? this.outline,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      brand: Color.lerp(brand, other.brand, t)!,
      onBrand: Color.lerp(onBrand, other.onBrand, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
    );
  }
}
