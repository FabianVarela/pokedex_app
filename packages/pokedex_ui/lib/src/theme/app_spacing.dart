import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/tokens/size_tokens.dart';

/// The spacing scale, as a theme extension so a theme can change it.
class const AppSpacing({
  final double xxs = SpacingTokens.space4,
  final double xs = SpacingTokens.space8,
  final double sm = SpacingTokens.space12,
  final double md = SpacingTokens.space16,
  final double lg = SpacingTokens.space24,
  final double xlg = SpacingTokens.space32,
  final double xxlg = SpacingTokens.space48,
}) extends ThemeExtension<AppSpacing> {
  @override
  AppSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xlg,
    double? xxlg,
  }) {
    return AppSpacing(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xlg: xlg ?? this.xlg,
      xxlg: xxlg ?? this.xxlg,
    );
  }

  @override
  AppSpacing lerp(AppSpacing? other, double t) {
    if (other is! AppSpacing) return this;
    return AppSpacing(
      xxs: lerpDouble(xxs, other.xxs, t)!,
      xs: lerpDouble(xs, other.xs, t)!,
      sm: lerpDouble(sm, other.sm, t)!,
      md: lerpDouble(md, other.md, t)!,
      lg: lerpDouble(lg, other.lg, t)!,
      xlg: lerpDouble(xlg, other.xlg, t)!,
      xxlg: lerpDouble(xxlg, other.xxlg, t)!,
    );
  }
}
