import 'package:pokedex_api/pokedex_api.dart';
import 'package:test/test.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('AbilityResponse.fromJson', () {
    test('reads the name and its translations', () {
      // Act & Assert
      expect(
        AbilityResponse.fromJson(Fixtures.ability()),
        const AbilityResponse(
          name: 'static',
          names: {'en': 'Static', 'es': 'Electricidad Estática'},
        ),
      );
    });

    test('throws a FormatException when a required field is missing', () {
      // Arrange
      final json = Fixtures.ability()..remove('names');

      // Act & Assert
      expect(() => AbilityResponse.fromJson(json), throwsFormatException);
    });
  });
}
