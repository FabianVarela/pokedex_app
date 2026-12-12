import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TypeColorTokens', () {
    test('has a color for every type of the PokéAPI', () {
      // Arrange
      const types = [
        'normal',
        'fighting',
        'flying',
        'poison',
        'ground',
        'rock',
        'bug',
        'ghost',
        'steel',
        'fire',
        'water',
        'grass',
        'electric',
        'psychic',
        'ice',
        'dragon',
        'dark',
        'fairy',
        'stellar',
      ];

      // Act
      final missing = types.where(
        (type) => !TypeColorTokens.byType.containsKey(type),
      );

      // Assert
      expect(missing, isEmpty);
    });
  });

  group('TextStyleTokens', () {
    test('uses the bundled Poppins font', () {
      // Act
      final family = TextStyleTokens.body.fontFamily;

      // Assert
      expect(family, 'packages/app_ui/Poppins');
    });
  });
}
