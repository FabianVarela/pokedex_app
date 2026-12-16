import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/tokens/color_tokens.dart';

/// The colors of the Pokédex as a device: its shell, the frame of its
/// screens, its lens and its lights.
class const AppDevice({
  /// The shell around the screens.
  required final Color shell,

  /// The shaded edges of the shell, such as the hinge.
  required final Color shellEdge,

  /// Icons and texts on the shell.
  required final Color onShell,

  /// Icons on the shell that are not selected.
  required final Color onShellMuted,

  /// Behind the selected destination on the shell.
  required final Color shellIndicator,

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
    onShell: ColorTokens.white,
    onShellMuted: ColorTokens.white75,
    shellIndicator: ColorTokens.white20,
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
    onShell: ColorTokens.white,
    onShellMuted: ColorTokens.white75,
    shellIndicator: ColorTokens.white20,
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
    Color? onShell,
    Color? onShellMuted,
    Color? shellIndicator,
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
      onShell: onShell ?? this.onShell,
      onShellMuted: onShellMuted ?? this.onShellMuted,
      shellIndicator: shellIndicator ?? this.shellIndicator,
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
      onShell: Color.lerp(onShell, other.onShell, t)!,
      onShellMuted: Color.lerp(onShellMuted, other.onShellMuted, t)!,
      shellIndicator: Color.lerp(shellIndicator, other.shellIndicator, t)!,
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
