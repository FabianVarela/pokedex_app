import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/tokens/color_tokens.dart';
import 'package:pokedex_ui/src/tokens/type_color_tokens.dart';

/// The color of each Pokémon type, keyed by its API name.
class const PokemonTypeColors({
  required final Map<String, Color> colors,
  required final Color fallback,
}) extends ThemeExtension<PokemonTypeColors> {
  static const standard = PokemonTypeColors(
    colors: TypeColorTokens.byType,
    fallback: TypeColorTokens.unknown,
  );

  /// The color of [type].
  Color of(String type) => colors[type] ?? fallback;

  /// A readable color for text and icons on top of the color of [type]:
  /// dark on light types such as electric, white on the others.
  Color onColorOf(String type) {
    return switch (ThemeData.estimateBrightnessForColor(of(type))) {
      Brightness.light => ColorTokens.gray900,
      Brightness.dark => ColorTokens.white,
    };
  }

  @override
  PokemonTypeColors copyWith({Map<String, Color>? colors, Color? fallback}) {
    return PokemonTypeColors(
      colors: colors ?? this.colors,
      fallback: fallback ?? this.fallback,
    );
  }

  @override
  PokemonTypeColors lerp(PokemonTypeColors? other, double t) {
    if (other is! PokemonTypeColors) return this;
    return PokemonTypeColors(
      colors: {
        for (final type in {...colors.keys, ...other.colors.keys})
          type: Color.lerp(of(type), other.of(type), t)!,
      },
      fallback: Color.lerp(fallback, other.fallback, t)!,
    );
  }
}
