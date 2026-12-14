import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

void main() {
  final themes = {'light': AppTheme.light, 'dark': AppTheme.dark};

  group('AppTheme', () {
    for (final MapEntry(key: name, value: theme) in themes.entries) {
      test('$name has every extension of the design system', () {
        // Act
        final extensions = [
          theme.extension<AppColors>(),
          theme.extension<AppDevice>(),
          theme.extension<PokemonTypeColors>(),
          theme.extension<AppSpacing>(),
          theme.extension<AppRadius>(),
          theme.extension<AppShadows>(),
          theme.extension<AppTextStyles>(),
        ];

        // Assert
        expect(extensions, everyElement(isNotNull));
      });

      test('$name uses the Pokédex red and Poppins', () {
        // Act
        final colors = theme.extension<AppColors>()!;

        // Assert
        expect(theme.colorScheme.primary, colors.brand);
        expect(theme.appBarTheme.backgroundColor, colors.brand);
        expect(
          theme.textTheme.bodyMedium?.fontFamily,
          'packages/pokedex_ui/Poppins',
        );
      });
    }

    test('light and dark have their brightness and colors', () {
      // Assert
      expect(AppTheme.light.brightness, Brightness.light);
      expect(AppTheme.dark.brightness, Brightness.dark);
      expect(AppTheme.light.extension<AppColors>(), AppColors.light);
      expect(AppTheme.dark.extension<AppColors>(), AppColors.dark);
      expect(AppTheme.light.extension<AppDevice>(), AppDevice.light);
      expect(AppTheme.dark.extension<AppDevice>(), AppDevice.dark);
    });
  });
}
