import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/router/app_routes.dart';

void main() {
  group('AppRoutes', () {
    test('builds the address of a detail', () {
      // Act
      final path = AppRoutes.pokemon(25);

      // Assert
      expect(path, '/pokemon/25');
    });

    test('builds the address of a detail opened from the favorites', () {
      // Act
      final path = AppRoutes.favorite(25);

      // Assert
      expect(path, '/favorites/pokemon/25');
    });
  });
}
