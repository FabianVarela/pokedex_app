import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/src/mappers/local_mapper.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

import '../../helpers/helpers.dart';

void main() {
  group('pokemon', () {
    test('maps a stored pokemon to the domain', () {
      // Act
      final result = storedPokemon(25, 'pikachu').toDomain();

      // Assert
      expect(result, summary(25, 'pikachu'));
    });

    test('maps a pokemon of the domain to storage', () {
      // Act
      final result = summary(25, 'pikachu').toStored();

      // Assert
      expect(result, storedPokemon(25, 'pikachu'));
    });
  });

  group('page', () {
    test('maps a page to storage and back', () {
      // Arrange
      final page = PokemonPage(items: [summary(1), summary(2)], hasMore: true);

      // Act
      final stored = page.toStored();

      // Assert
      expect(
        stored,
        StoredPage(items: [storedPokemon(1), storedPokemon(2)], hasMore: true),
      );
      expect(stored.toDomain(), page);
    });
  });

  group('detail', () {
    test('maps a detail of the domain to storage', () {
      // Act
      final result = domainDetail().toStored(speciesId: 25);

      // Assert
      expect(result, storedDetail());
    });

    test('maps a stored detail to the domain', () {
      // Act
      final result = storedDetail().toDomain();

      // Assert
      expect(result, domainDetail());
    });

    test('maps unknown stored values without failing', () {
      // Arrange
      const stored = StoredPokemonDetail(
        id: 25,
        name: 'pikachu',
        imageUrl: 'https://sprites/25.png',
        artworkUrl: null,
        heightInMeters: 0.4,
        weightInKilograms: 6,
        baseExperience: null,
        types: ['shadow'],
        stats: {'accuracy': 100, 'speed': 90},
        abilities: {},
      );

      // Act
      final result = stored.toDomain();

      // Assert
      expect(result.types, [PokemonType.unknown]);
      expect(result.stats, const [
        PokemonStat(kind: PokemonStatKind.speed, value: 90),
      ]);
    });
  });
}
