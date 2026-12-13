import 'package:material_ui/material_ui.dart';

/// The type scale of the Pokédex design: Poppins, bundled with this package
/// so it works offline and on the web without a request to Google Fonts.
abstract final class TypographyTokens {
  static const fontFamily = 'Poppins';
  static const fontPackage = 'pokedex_ui';

  static const double size10 = 10;
  static const double size12 = 12;
  static const double size14 = 14;
  static const double size16 = 16;
  static const double size20 = 20;
  static const double size24 = 24;
  static const double size32 = 32;

  static const regular = FontWeight.w400;
  static const medium = FontWeight.w500;
  static const semiBold = FontWeight.w600;
  static const bold = FontWeight.w700;

  static const double heightTight = 1.2;
  static const double heightNormal = 1.4;
}

/// The composite text styles of the type scale, without color.
abstract final class TextStyleTokens {
  static const headline = TextStyle(
    fontFamily: TypographyTokens.fontFamily,
    package: TypographyTokens.fontPackage,
    fontSize: TypographyTokens.size24,
    fontWeight: TypographyTokens.bold,
    height: TypographyTokens.heightTight,
  );

  static const title = TextStyle(
    fontFamily: TypographyTokens.fontFamily,
    package: TypographyTokens.fontPackage,
    fontSize: TypographyTokens.size32,
    fontWeight: TypographyTokens.bold,
    height: TypographyTokens.heightTight,
  );

  static const subtitle = TextStyle(
    fontFamily: TypographyTokens.fontFamily,
    package: TypographyTokens.fontPackage,
    fontSize: TypographyTokens.size16,
    fontWeight: TypographyTokens.bold,
    height: TypographyTokens.heightNormal,
  );

  static const body = TextStyle(
    fontFamily: TypographyTokens.fontFamily,
    package: TypographyTokens.fontPackage,
    fontSize: TypographyTokens.size14,
    fontWeight: TypographyTokens.regular,
    height: TypographyTokens.heightNormal,
  );

  static const bodySmall = TextStyle(
    fontFamily: TypographyTokens.fontFamily,
    package: TypographyTokens.fontPackage,
    fontSize: TypographyTokens.size12,
    fontWeight: TypographyTokens.regular,
    height: TypographyTokens.heightNormal,
  );

  static const label = TextStyle(
    fontFamily: TypographyTokens.fontFamily,
    package: TypographyTokens.fontPackage,
    fontSize: TypographyTokens.size12,
    fontWeight: TypographyTokens.semiBold,
    height: TypographyTokens.heightNormal,
  );

  static const caption = TextStyle(
    fontFamily: TypographyTokens.fontFamily,
    package: TypographyTokens.fontPackage,
    fontSize: TypographyTokens.size10,
    fontWeight: TypographyTokens.medium,
    height: TypographyTokens.heightNormal,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
