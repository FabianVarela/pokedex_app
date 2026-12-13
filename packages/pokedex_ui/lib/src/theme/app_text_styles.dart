import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/tokens/typography_tokens.dart';

/// The text styles of the Pokédex, without color: it comes from the theme.
class const AppTextStyles({
  /// The title of a screen, such as "Pokédex".
  final TextStyle headline = TextStyleTokens.headline,

  /// The name of a Pokémon on its detail.
  final TextStyle title = TextStyleTokens.title,

  /// The heading of a section.
  final TextStyle subtitle = TextStyleTokens.subtitle,
  final TextStyle body = TextStyleTokens.body,
  final TextStyle bodySmall = TextStyleTokens.bodySmall,

  /// Short texts that name something, such as a type or a stat.
  final TextStyle label = TextStyleTokens.label,

  /// The smallest text, such as the number on a card.
  final TextStyle caption = TextStyleTokens.caption,
}) extends ThemeExtension<AppTextStyles> {
  @override
  AppTextStyles copyWith({
    TextStyle? headline,
    TextStyle? title,
    TextStyle? subtitle,
    TextStyle? body,
    TextStyle? bodySmall,
    TextStyle? label,
    TextStyle? caption,
  }) {
    return AppTextStyles(
      headline: headline ?? this.headline,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      body: body ?? this.body,
      bodySmall: bodySmall ?? this.bodySmall,
      label: label ?? this.label,
      caption: caption ?? this.caption,
    );
  }

  @override
  AppTextStyles lerp(AppTextStyles? other, double t) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      headline: TextStyle.lerp(headline, other.headline, t)!,
      title: TextStyle.lerp(title, other.title, t)!,
      subtitle: TextStyle.lerp(subtitle, other.subtitle, t)!,
      body: TextStyle.lerp(body, other.body, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      label: TextStyle.lerp(label, other.label, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
    );
  }
}
