import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/src/mappers/remote_mapper.dart';

import '../../helpers/helpers.dart';

void main() {
  group('PokemonListResponseMapper', () {
    test('builds each thumbnail from the id', () {
      // Arrange
      final response = listResponse(hasNext: false);

      // Act
      final result = response.toDomain();

      // Assert
      expect(result, domainPage(hasMore: false));
    });
  });

  group('PokemonDetailResponseMapper', () {
    test('converts units and maps types, stats and abilities', () {
      // Act
      final result = detailResponse().toDomain();

      // Assert
      expect(result, domainDetail());
    });

    test('falls back to the built thumbnail without a sprite', () {
      // Arrange
      final response = detailResponse(spriteUrl: null);

      // Act
      final result = response.toDomain();

      // Assert
      expect(result.summary.imageUrl, PokeApiSprites.thumbnail(25));
    });

    test('maps a type it does not know to unknown', () {
      // Arrange
      final response = detailResponse(types: ['electric', 'shadow']);

      // Act
      final result = response.toDomain();

      // Assert
      expect(result.types, [PokemonType.electric, PokemonType.unknown]);
    });

    test('drops a stat it does not know', () {
      // Arrange
      final response = detailResponse(
        stats: const [
          PokemonStatResponse(name: 'speed', baseStat: 90),
          PokemonStatResponse(name: 'accuracy', baseStat: 100),
        ],
      );

      // Act
      final result = response.toDomain();

      // Assert
      expect(result.stats, const [
        PokemonStat(kind: PokemonStatKind.speed, value: 90),
      ]);
    });
  });

  group('PokemonSpeciesResponseMapper', () {
    test('stores the texts as they come', () {
      // Act & Assert
      expect(speciesResponse().toStored(), storedSpecies());
    });
  });

  group('AbilityResponseMapper', () {
    test('stores the names as they come', () {
      // Act & Assert
      expect(abilityResponse('static').toStored(), storedAbility('static'));
    });
  });
}
