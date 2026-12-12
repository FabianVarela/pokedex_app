import 'package:pokedex_api/pokedex_api.dart';
import 'package:test/test.dart';

void main() {
  group('NamedResource.fromJson', () {
    test('takes the id from the end of the url', () {
      // Act & Assert
      expect(
        NamedResource.fromJson(const {
          'name': 'pikachu',
          'url': 'https://pokeapi.co/api/v2/pokemon/25/',
        }),
        const NamedResource(id: 25, name: 'pikachu'),
      );
    });

    test('accepts a url without a trailing slash', () {
      // Act & Assert
      expect(
        NamedResource.fromJson(const {
          'name': 'clefable-mega',
          'url': 'https://pokeapi.co/api/v2/pokemon/10278',
        }).id,
        10278,
      );
    });

    test('throws a FormatException when the url has no id', () {
      // Act & Assert
      expect(
        () => NamedResource.fromJson(const {
          'name': 'pikachu',
          'url': 'https://pokeapi.co/api/v2/pokemon/pikachu/',
        }),
        throwsFormatException,
      );
    });

    test('throws a FormatException when a field is missing', () {
      // Act & Assert
      expect(
        () => NamedResource.fromJson(const {'name': 'pikachu'}),
        throwsFormatException,
      );
      expect(() => NamedResource.fromJson(null), throwsFormatException);
    });
  });
}
