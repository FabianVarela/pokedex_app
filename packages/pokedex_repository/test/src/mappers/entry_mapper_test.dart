import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/src/mappers/entry_mapper.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

import '../../helpers/helpers.dart';

void main() {
  final abilities = [storedAbility('static'), storedAbility('lightning-rod')];

  group('StoredSpeciesMapper', () {
    test('builds the entry in the language asked for', () {
      // Act
      final entry = storedSpecies().toEntry(
        languageCode: 'es',
        pokemonName: 'pikachu',
        abilities: abilities,
      );

      // Assert
      expect(entry, spanishEntry);
    });

    test('falls back to English when there is no description', () {
      // Act
      final entry = storedSpecies().toEntry(
        languageCode: 'fr',
        pokemonName: 'pikachu',
        abilities: abilities,
      );

      // Assert
      expect(
        entry,
        const PokedexEntry(
          languageCode: 'en',
          name: 'Pikachu',
          genus: 'Mouse Pokémon',
          description: 'It keeps its tail raised.',
          abilityNames: {'static': 'Static', 'lightning-rod': 'Lightning Rod'},
        ),
      );
    });

    test('keeps what it can when texts are missing', () {
      // Arrange
      const species = StoredSpecies(
        id: 25,
        names: {},
        genera: {},
        flavorTexts: {},
      );

      // Act
      final entry = species.toEntry(
        languageCode: 'es',
        pokemonName: 'pikachu',
        abilities: [
          const StoredAbility(name: 'static', names: {'en': 'Static'}),
          const StoredAbility(name: 'unnamed', names: {'ja': '名前'}),
        ],
      );

      // Assert
      expect(
        entry,
        const PokedexEntry(
          languageCode: 'en',
          name: 'pikachu',
          genus: null,
          description: null,
          abilityNames: {'static': 'Static'},
        ),
      );
    });
  });

  group('cleanFlavorText', () {
    final texts = {
      'Levanta la\ncola.': 'Levanta la cola.',
      'It keeps its tail\fraised.': 'It keeps its tail raised.',
      'Stores elec­\ntricity.': 'Stores electricity.',
      'When several of\nthese POKéMON gather':
          'When several of these '
          'Pokémon gather',
      '  Spaced  out\n\n': 'Spaced out',
    };
    for (final MapEntry(key: text, value: cleaned) in texts.entries) {
      test('cleans ${text.replaceAll(RegExp(r'\s'), '·')}', () {
        // Act & Assert
        expect(cleanFlavorText(text), cleaned);
      });
    }
  });
}
