import 'package:pokedex_api/pokedex_api.dart';
import 'package:test/test.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('PokemonSpeciesResponse.fromJson', () {
    test('reads the texts by language, the latest entry of each', () {
      // Act & Assert
      expect(
        PokemonSpeciesResponse.fromJson(Fixtures.pokemonSpecies()),
        const PokemonSpeciesResponse(
          id: 25,
          names: {'en': 'Pikachu', 'es': 'Pikachu'},
          genera: {'en': 'Mouse Pokémon', 'es': 'Pokémon Ratón'},
          flavorTexts: {
            'en': 'It keeps its tail\fraised.',
            'es': 'Levanta la cola.',
          },
        ),
      );
    });

    test('throws a FormatException when a required field is missing', () {
      // Arrange
      final json = Fixtures.pokemonSpecies()..remove('genera');

      // Act & Assert
      expect(
        () => PokemonSpeciesResponse.fromJson(json),
        throwsFormatException,
      );
    });

    final invalidItems = <String, Object?>{
      'without language': {'name': 'Pikachu'},
      'without text': {
        'language': <String, Object?>{'name': 'en'},
      },
      'not a map': 'Pikachu',
    };
    for (final MapEntry(:key, :value) in invalidItems.entries) {
      test('throws a FormatException for a text $key', () {
        // Arrange
        final json = Fixtures.pokemonSpecies()..['names'] = [value];

        // Act & Assert
        expect(
          () => PokemonSpeciesResponse.fromJson(json),
          throwsFormatException,
        );
      });
    }
  });
}
