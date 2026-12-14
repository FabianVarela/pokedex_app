import 'package:pokedex_api/pokedex_api.dart';
import 'package:test/test.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('PokemonDetailResponse.fromJson', () {
    test('reads the fields the app uses, sorted by slot', () {
      // Act & Assert
      expect(
        PokemonDetailResponse.fromJson(Fixtures.pokemonDetail()),
        const PokemonDetailResponse(
          id: 25,
          name: 'pikachu',
          height: 4,
          weight: 60,
          baseExperience: 112,
          types: ['electric', 'flying'],
          stats: [
            PokemonStatResponse(name: 'hp', baseStat: 35),
            PokemonStatResponse(name: 'speed', baseStat: 90),
          ],
          abilities: [
            PokemonAbilityResponse(name: 'static', isHidden: false),
            PokemonAbilityResponse(name: 'lightning-rod', isHidden: true),
          ],
          spriteUrl: 'https://sprites/25.png',
          artworkUrl: 'https://artwork/25.png',
          speciesId: 25,
          cryUrl: 'https://cries/latest/25.ogg',
        ),
      );
    });

    test('leaves the optional fields null when they are missing', () {
      // Arrange
      final json = Fixtures.pokemonDetail()
        ..['base_experience'] = null
        ..['sprites'] = <String, Object?>{'front_default': null}
        ..remove('species')
        ..remove('cries');

      // Act
      final response = PokemonDetailResponse.fromJson(json);

      // Assert
      expect(response.baseExperience, isNull);
      expect(response.spriteUrl, isNull);
      expect(response.artworkUrl, isNull);
      expect(response.speciesId, isNull);
      expect(response.cryUrl, isNull);
    });

    test('throws a FormatException when the species is invalid', () {
      // Arrange
      final json = Fixtures.pokemonDetail()
        ..['species'] = <String, Object?>{'name': 'pikachu'};

      // Act & Assert
      expect(() => PokemonDetailResponse.fromJson(json), throwsFormatException);
    });

    test('throws a FormatException when a required field is missing', () {
      // Arrange
      final json = Fixtures.pokemonDetail()..remove('height');

      // Act & Assert
      expect(() => PokemonDetailResponse.fromJson(json), throwsFormatException);
    });

    final invalidItems = <String, Object?>{
      'types': {'slot': 1, 'type': 'electric'},
      'stats': {
        'base_stat': '35',
        'stat': <String, Object?>{'name': 'hp'},
      },
      'abilities': {
        'slot': 1,
        'ability': <String, Object?>{'name': 'static'},
      },
    };
    for (final MapEntry(:key, :value) in invalidItems.entries) {
      test('throws a FormatException when an item of $key is invalid', () {
        // Arrange
        final json = Fixtures.pokemonDetail()..[key] = [value];

        // Act & Assert
        expect(
          () => PokemonDetailResponse.fromJson(json),
          throwsFormatException,
        );
      });
    }

    test('throws a FormatException when an item has no slot', () {
      // Arrange
      final json = Fixtures.pokemonDetail()
        ..['types'] = [
          {
            'type': {'name': 'electric'},
          },
        ];

      // Act & Assert
      expect(() => PokemonDetailResponse.fromJson(json), throwsFormatException);
    });
  });
}
