import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/theme/app_colors.dart';
import 'package:pokedex_ui/src/theme/app_device.dart';
import 'package:pokedex_ui/src/theme/app_radius.dart';
import 'package:pokedex_ui/src/theme/app_shadows.dart';
import 'package:pokedex_ui/src/theme/app_spacing.dart';
import 'package:pokedex_ui/src/theme/app_text_styles.dart';
import 'package:pokedex_ui/src/theme/pokemon_type_colors.dart';
import 'package:pokedex_ui/src/tokens/size_tokens.dart';
import 'package:pokedex_ui/src/tokens/typography_tokens.dart';

/// The light and dark themes of the Pokédex.
///
/// Both are built from the same tokens: only [AppColors], [AppDevice] and
/// [AppShadows] change between them.
abstract final class AppTheme {
  static ThemeData get light => _build(
    colors: AppColors.light,
    device: AppDevice.light,
    shadows: AppShadows.light,
    brightness: .light,
  );

  static ThemeData get dark => _build(
    colors: AppColors.dark,
    device: AppDevice.dark,
    shadows: AppShadows.dark,
    brightness: .dark,
  );

  static ThemeData _build({
    required AppColors colors,
    required AppDevice device,
    required AppShadows shadows,
    required Brightness brightness,
  }) {
    const textStyles = AppTextStyles();
    const radius = AppRadius();
    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.brand,
      brightness: brightness,
      primary: colors.brand,
      onPrimary: colors.onBrand,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      onSurfaceVariant: colors.textSecondary,
      outline: colors.outline,
      outlineVariant: colors.outline,
    );
    final textTheme = TextTheme(
      headlineSmall: textStyles.headline,
      titleLarge: textStyles.subtitle.copyWith(
        fontSize: TypographyTokens.size20,
      ),
      titleMedium: textStyles.subtitle,
      bodyLarge: textStyles.body.copyWith(fontSize: TypographyTokens.size16),
      bodyMedium: textStyles.body,
      bodySmall: textStyles.bodySmall,
      labelLarge: textStyles.label.copyWith(fontSize: TypographyTokens.size14),
      labelMedium: textStyles.label,
      labelSmall: textStyles.caption,
    ).apply(bodyColor: colors.textPrimary, displayColor: colors.textPrimary);

    return ThemeData(
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      fontFamily: TypographyTokens.fontFamily,
      package: TypographyTokens.fontPackage,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.brand,
        foregroundColor: colors.onBrand,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textStyles.headline.copyWith(color: colors.onBrand),
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: .circular(radius.md)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        hintStyle: textStyles.body.copyWith(color: colors.textSecondary),
        contentPadding: const .symmetric(
          horizontal: SpacingTokens.space16,
          vertical: SpacingTokens.space12,
        ),
        border: OutlineInputBorder(
          borderRadius: .circular(radius.pill),
          borderSide: .none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(radius.pill),
          borderSide: BorderSide(color: colors.brand, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.brand,
          foregroundColor: colors.onBrand,
          textStyle: textStyles.label.copyWith(
            fontSize: TypographyTokens.size14,
          ),
          shape: RoundedRectangleBorder(borderRadius: .circular(radius.pill)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        indicatorColor: colors.brand.withValues(alpha: 0.15),
        iconTheme: WidgetStateProperty.fromMap({
          WidgetState.selected: IconThemeData(color: colors.brand),
          WidgetState.any: IconThemeData(color: colors.textSecondary),
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colors.surface,
        indicatorColor: colors.brand.withValues(alpha: 0.15),
        selectedIconTheme: IconThemeData(color: colors.brand),
        unselectedIconTheme: IconThemeData(color: colors.textSecondary),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: colors.brand),
      dividerTheme: DividerThemeData(color: colors.outline, space: 1),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.textPrimary,
        contentTextStyle: textStyles.body.copyWith(color: colors.surface),
        shape: RoundedRectangleBorder(borderRadius: .circular(radius.md)),
      ),
      extensions: [
        colors,
        device,
        shadows,
        PokemonTypeColors.standard,
        textStyles,
        const AppSpacing(),
        radius,
      ],
    );
  }
}
