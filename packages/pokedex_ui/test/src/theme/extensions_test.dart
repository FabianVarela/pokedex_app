import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

void main() {
  group('AppColors', () {
    test('copyWith replaces only the given colors', () {
      // Act
      final result = AppColors.light.copyWith(brand: Colors.blue);

      // Assert
      expect(result.brand, Colors.blue);
      expect(result.surface, AppColors.light.surface);
    });

    test('copyWith without arguments keeps every color', () {
      // Act
      final result = AppColors.light.copyWith();

      // Assert
      expect(result.brand, AppColors.light.brand);
      expect(result.onBrand, AppColors.light.onBrand);
      expect(result.background, AppColors.light.background);
      expect(result.surfaceVariant, AppColors.light.surfaceVariant);
      expect(result.textPrimary, AppColors.light.textPrimary);
      expect(result.textSecondary, AppColors.light.textSecondary);
      expect(result.outline, AppColors.light.outline);
    });

    test('lerp blends with another theme', () {
      // Act
      final result = AppColors.light.lerp(AppColors.dark, 1);

      // Assert
      expect(result.brand, AppColors.dark.brand);
      expect(result.outline, AppColors.dark.outline);
    });

    test('lerp keeps itself without another theme', () {
      // Act
      final result = AppColors.light.lerp(null, 0.5);

      // Assert
      expect(result, same(AppColors.light));
    });
  });

  group('AppDevice', () {
    test('copyWith replaces only the given colors', () {
      // Act
      final result = AppDevice.light.copyWith(lens: Colors.green);

      // Assert
      expect(result.lens, Colors.green);
      expect(result.shell, AppDevice.light.shell);
    });

    test('copyWith without arguments keeps every color', () {
      // Act
      final result = AppDevice.light.copyWith();

      // Assert
      expect(
        [
          result.shell,
          result.shellEdge,
          result.onShell,
          result.onShellMuted,
          result.shellIndicator,
          result.bezel,
          result.screenBorder,
          result.lens,
          result.lensShade,
          result.lensRing,
          result.lensGlow,
          result.lightRed,
          result.lightYellow,
          result.lightGreen,
        ],
        [
          AppDevice.light.shell,
          AppDevice.light.shellEdge,
          AppDevice.light.onShell,
          AppDevice.light.onShellMuted,
          AppDevice.light.shellIndicator,
          AppDevice.light.bezel,
          AppDevice.light.screenBorder,
          AppDevice.light.lens,
          AppDevice.light.lensShade,
          AppDevice.light.lensRing,
          AppDevice.light.lensGlow,
          AppDevice.light.lightRed,
          AppDevice.light.lightYellow,
          AppDevice.light.lightGreen,
        ],
      );
    });

    test('lerp blends with another theme', () {
      // Act
      final result = AppDevice.light.lerp(AppDevice.dark, 1);

      // Assert
      expect(result.shell, AppDevice.dark.shell);
      expect(result.bezel, AppDevice.dark.bezel);
      expect(result.lensRing, AppDevice.dark.lensRing);
    });

    test('lerp keeps itself without another theme', () {
      // Act
      final result = AppDevice.light.lerp(null, 0.5);

      // Assert
      expect(result, same(AppDevice.light));
    });
  });

  group('PokemonTypeColors', () {
    test('of returns the color of a known type', () {
      // Act
      final result = PokemonTypeColors.standard.of('fire');

      // Assert
      expect(result, TypeColorTokens.byType['fire']);
    });

    test('of falls back for an unknown type', () {
      // Act
      final result = PokemonTypeColors.standard.of('shadow');

      // Assert
      expect(result, TypeColorTokens.unknown);
    });

    test('onColorOf is dark on light types and white on dark ones', () {
      // Act
      final onElectric = PokemonTypeColors.standard.onColorOf('electric');
      final onFighting = PokemonTypeColors.standard.onColorOf('fighting');

      // Assert
      expect(onElectric, ColorTokens.gray900);
      expect(onFighting, ColorTokens.white);
    });

    test('copyWith replaces the given values', () {
      // Act
      final result = PokemonTypeColors.standard.copyWith(
        colors: {'fire': Colors.red},
      );

      // Assert
      expect(result.of('fire'), Colors.red);
      expect(result.fallback, TypeColorTokens.unknown);
      expect(
        PokemonTypeColors.standard.copyWith().colors,
        TypeColorTokens.byType,
      );
    });

    test('lerp blends every type of both sides', () {
      // Arrange
      const other = PokemonTypeColors(
        colors: {'custom': Colors.black},
        fallback: Colors.black,
      );

      // Act
      final result = PokemonTypeColors.standard.lerp(other, 1);

      // Assert
      expect(result.of('fire'), Colors.black);
      expect(result.of('custom'), Colors.black);
      expect(
        PokemonTypeColors.standard.lerp(null, 1),
        same(PokemonTypeColors.standard),
      );
    });
  });

  group('AppSpacing', () {
    test('follows the 4 point scale', () {
      // Act
      const spacing = AppSpacing();

      // Assert
      expect(
        [
          spacing.xxs,
          spacing.xs,
          spacing.sm,
          spacing.md,
          spacing.lg,
          spacing.xlg,
          spacing.xxlg,
        ],
        [4, 8, 12, 16, 24, 32, 48],
      );
    });

    test('copyWith and lerp change every value', () {
      // Arrange
      const spacing = AppSpacing();
      final doubled = spacing.copyWith(
        xxs: 8,
        xs: 16,
        sm: 24,
        md: 32,
        lg: 48,
        xlg: 64,
        xxlg: 96,
      );

      // Act
      final result = spacing.lerp(doubled, 0.5);

      // Assert
      expect(result.xxs, 6);
      expect(result.xxlg, 72);
      expect(spacing.copyWith().md, 16);
      expect(spacing.lerp(null, 0.5), same(spacing));
    });
  });

  group('AppRadius', () {
    test('copyWith and lerp change every value', () {
      // Arrange
      const radius = AppRadius();
      final larger = radius.copyWith(sm: 8, md: 16, lg: 24, xl: 32, pill: 1000);

      // Act
      final result = radius.lerp(larger, 0.5);

      // Assert
      expect(result.sm, 6);
      expect(result.md, 12);
      expect(result.xl, 24);
      expect(radius.copyWith().lg, 12);
      expect(radius.lerp(null, 0.5), same(radius));
    });
  });

  group('AppShadows', () {
    test('copyWith and lerp change the shadows', () {
      // Act
      final copied = AppShadows.light.copyWith(card: const []);
      final result = AppShadows.light.lerp(AppShadows.dark, 1);

      // Assert
      expect(copied.card, isEmpty);
      expect(copied.cardRaised, AppShadows.light.cardRaised);
      expect(AppShadows.light.copyWith().card, AppShadows.light.card);
      expect(result.card.single.color, AppShadows.dark.card.single.color);
      expect(AppShadows.light.lerp(null, 1), same(AppShadows.light));
    });
  });

  group('AppTextStyles', () {
    test('copyWith and lerp change the styles', () {
      // Arrange
      const styles = AppTextStyles();
      const big = TextStyle(fontSize: 40);
      final bigger = styles.copyWith(
        headline: big,
        title: big,
        subtitle: big,
        body: big,
        bodySmall: big,
        label: big,
        caption: big,
      );

      // Act
      final result = styles.lerp(bigger, 1);

      // Assert
      expect(result.headline.fontSize, 40);
      expect(result.caption.fontSize, 40);
      expect(styles.copyWith().body, TextStyleTokens.body);
      expect(styles.lerp(null, 1), same(styles));
    });
  });
}
