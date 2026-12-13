import 'package:material_ui/material_ui.dart';

/// The shadows of raised elements.
class const AppShadows({
  /// A card at rest.
  required final List<BoxShadow> card,

  /// A card under the pointer or focused.
  required final List<BoxShadow> cardRaised,
}) extends ThemeExtension<AppShadows> {
  static const light = AppShadows(
    card: [
      BoxShadow(color: Color(0x33000000), offset: Offset(0, 1), blurRadius: 3),
    ],
    cardRaised: [
      BoxShadow(color: Color(0x40000000), offset: Offset(0, 4), blurRadius: 12),
    ],
  );

  static const dark = AppShadows(
    card: [
      BoxShadow(color: Color(0x66000000), offset: Offset(0, 1), blurRadius: 3),
    ],
    cardRaised: [
      BoxShadow(color: Color(0x80000000), offset: Offset(0, 4), blurRadius: 12),
    ],
  );

  @override
  AppShadows copyWith({List<BoxShadow>? card, List<BoxShadow>? cardRaised}) {
    return AppShadows(
      card: card ?? this.card,
      cardRaised: cardRaised ?? this.cardRaised,
    );
  }

  @override
  AppShadows lerp(AppShadows? other, double t) {
    if (other is! AppShadows) return this;
    return AppShadows(
      card: BoxShadow.lerpList(card, other.card, t)!,
      cardRaised: BoxShadow.lerpList(cardRaised, other.cardRaised, t)!,
    );
  }
}
