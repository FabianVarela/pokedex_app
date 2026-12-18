import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/theme/app_colors.dart';
import 'package:pokedex_ui/src/theme/app_device.dart';
import 'package:pokedex_ui/src/theme/app_radius.dart';
import 'package:pokedex_ui/src/theme/app_shadows.dart';
import 'package:pokedex_ui/src/theme/app_spacing.dart';
import 'package:pokedex_ui/src/theme/app_text_styles.dart';
import 'package:pokedex_ui/src/theme/pokemon_type_colors.dart';

/// Short access to the theme extensions of the design system.
extension AppThemeBuildContext on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;

  AppDevice get appDevice => Theme.of(this).extension<AppDevice>()!;

  PokemonTypeColors get typeColors =>
      Theme.of(this).extension<PokemonTypeColors>()!;

  AppSpacing get appSpacing => Theme.of(this).extension<AppSpacing>()!;

  AppRadius get appRadius => Theme.of(this).extension<AppRadius>()!;

  AppShadows get appShadows => Theme.of(this).extension<AppShadows>()!;

  AppTextStyles get appTextStyles => Theme.of(this).extension<AppTextStyles>()!;
}
