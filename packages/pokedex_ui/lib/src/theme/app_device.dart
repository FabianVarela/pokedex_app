import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/tokens/color_tokens.dart';

/// The colors of the Pokédex as a device: its shell, the frame of its
/// screens, its lens and its lights.
class const AppDevice({
  /// The shell around the screens.
  required final Color shell,

  /// The shaded edges of the shell, such as the hinge.
  required final Color shellEdge,

  /// The frame around each screen.
  required final Color bezel,

  /// The thin line where a screen meets its frame.
  required final Color screenBorder,

  /// The lens, from its center to its edge.
  required final Color lens,
  required final Color lensShade,

  /// The ring around the lens.
  required final Color lensRing,

  /// The light of the lens while it is active.
  required final Color lensGlow,
  required final Color lightRed,
  required final Color lightYellow,
  required final Color lightGreen,
}) extends ThemeExtension<AppDevice> {
  static const light = AppDevice(
    shell: ColorTokens.pokedexRed,
    shellEdge: ColorTokens.pokedexRedDeep,
    bezel: ColorTokens.gray100,
    screenBorder: ColorTokens.gray900,
    lens: ColorTokens.lensBlue,
    lensShade: ColorTokens.lensBlueDeep,
    lensRing: ColorTokens.white,
    lensGlow: ColorTokens.lensGlow,
    lightRed: ColorTokens.lightRed,
    lightYellow: ColorTokens.lightYellow,
    lightGreen: ColorTokens.lightGreen,
  );

  static const dark = AppDevice(
    shell: ColorTokens.pokedexRedDark,
    shellEdge: ColorTokens.pokedexRedNight,
    bezel: ColorTokens.night600,
    screenBorder: ColorTokens.black,
    lens: ColorTokens.lensBlue,
    lensShade: ColorTokens.lensBlueDeep,
    lensRing: ColorTokens.night50,
    lensGlow: ColorTokens.lensGlow,
    lightRed: ColorTokens.lightRed,
    lightYellow: ColorTokens.lightYellow,
    lightGreen: ColorTokens.lightGreen,
  );

  @override
  AppDevice copyWith({
    Color? shell,
    Color? shellEdge,
    Color? bezel,
    Color? screenBorder,
    Color? lens,
    Color? lensShade,
    Color? lensRing,
    Color? lensGlow,
    Color? lightRed,
    Color? lightYellow,
    Color? lightGreen,
  }) {
    return AppDevice(
      shell: shell ?? this.shell,
      shellEdge: shellEdge ?? this.shellEdge,
      bezel: bezel ?? this.bezel,
      screenBorder: screenBorder ?? this.screenBorder,
      lens: lens ?? this.lens,
      lensShade: lensShade ?? this.lensShade,
      lensRing: lensRing ?? this.lensRing,
      lensGlow: lensGlow ?? this.lensGlow,
      lightRed: lightRed ?? this.lightRed,
      lightYellow: lightYellow ?? this.lightYellow,
      lightGreen: lightGreen ?? this.lightGreen,
    );
  }

  @override
  AppDevice lerp(AppDevice? other, double t) {
    if (other is! AppDevice) return this;
    return AppDevice(
      shell: Color.lerp(shell, other.shell, t)!,
      shellEdge: Color.lerp(shellEdge, other.shellEdge, t)!,
      bezel: Color.lerp(bezel, other.bezel, t)!,
      screenBorder: Color.lerp(screenBorder, other.screenBorder, t)!,
      lens: Color.lerp(lens, other.lens, t)!,
      lensShade: Color.lerp(lensShade, other.lensShade, t)!,
      lensRing: Color.lerp(lensRing, other.lensRing, t)!,
      lensGlow: Color.lerp(lensGlow, other.lensGlow, t)!,
      lightRed: Color.lerp(lightRed, other.lightRed, t)!,
      lightYellow: Color.lerp(lightYellow, other.lightYellow, t)!,
      lightGreen: Color.lerp(lightGreen, other.lightGreen, t)!,
    );
  }
}
