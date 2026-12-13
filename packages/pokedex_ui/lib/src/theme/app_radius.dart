import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/tokens/size_tokens.dart';

/// The corner radius scale.
class const AppRadius({
  final double sm = RadiusTokens.radius4,
  final double md = RadiusTokens.radius8,
  final double lg = RadiusTokens.radius12,
  final double xl = RadiusTokens.radius16,
  final double pill = RadiusTokens.radiusPill,
}) extends ThemeExtension<AppRadius> {
  @override
  AppRadius copyWith({
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? pill,
  }) {
    return AppRadius(
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      pill: pill ?? this.pill,
    );
  }

  @override
  AppRadius lerp(AppRadius? other, double t) {
    if (other is! AppRadius) return this;
    return AppRadius(
      sm: lerpDouble(sm, other.sm, t)!,
      md: lerpDouble(md, other.md, t)!,
      lg: lerpDouble(lg, other.lg, t)!,
      xl: lerpDouble(xl, other.xl, t)!,
      pill: lerpDouble(pill, other.pill, t)!,
    );
  }
}
