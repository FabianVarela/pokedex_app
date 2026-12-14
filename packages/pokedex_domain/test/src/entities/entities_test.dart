import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:test/test.dart';

void main() {
  PokemonSummary summary({
    int id = 25,
    String name = 'pikachu',
    String imageUrl = 'https://example.com/25.png',
  }) => PokemonSummary(id: id, name: name, imageUrl: imageUrl);

  PokemonDetail detail({
    PokemonSummary? pokemon,
    String? artworkUrl = 'https://example.com/artwork/25.png',
    double heightInMeters = 0.4,
    double weightInKilograms = 6,
    int? baseExperience = 112,
    PokemonType type = .electric,
    int speed = 90,
    bool isHidden = false,
    String? cryUrl = 'https://example.com/cries/25.ogg',
  }) => PokemonDetail(
    summary: pokemon ?? summary(),
    artworkUrl: artworkUrl,
    heightInMeters: heightInMeters,
    weightInKilograms: weightInKilograms,
    baseExperience: baseExperience,
    types: [type],
    stats: [PokemonStat(kind: .speed, value: speed)],
    abilities: [PokemonAbility(name: 'static', isHidden: isHidden)],
    cryUrl: cryUrl,
  );

  PokedexEntry entry({
    String languageCode = 'es',
    String name = 'Pikachu',
    String? genus = 'Pokémon Ratón',
    String? description = 'Almacena electricidad en las mejillas.',
    String abilityName = 'Electricidad Estática',
  }) => PokedexEntry(
    languageCode: languageCode,
    name: name,
    genus: genus,
    description: description,
    abilityNames: {'static': abilityName},
  );

  PokemonPage page({int id = 25, bool hasMore = true}) => PokemonPage(
    items: [summary(id: id)],
    hasMore: hasMore,
  );

  group('PokemonSummary', () {
    test('compares by value', () {
      // Act & Assert
      expect(summary(), summary());
      expect(summary(), isNot(summary(id: 26)));
      expect(summary(), isNot(summary(name: 'raichu')));
      expect(summary(), isNot(summary(imageUrl: 'https://example.com')));
    });
  });

  group('PokemonPage', () {
    test('compares by value', () {
      // Act & Assert
      expect(page(), page());
      expect(page(), isNot(page(id: 26)));
      expect(page(), isNot(page(hasMore: false)));
    });
  });

  group('PokemonDetail', () {
    test('compares by value', () {
      // Act & Assert
      expect(detail(), detail());
    });

    test('differs when any of its data differs', () {
      // Arrange
      final others = [
        detail(pokemon: summary(id: 26)),
        detail(artworkUrl: null),
        detail(heightInMeters: 1),
        detail(weightInKilograms: 1),
        detail(baseExperience: null),
        detail(type: .fire),
        detail(speed: 1),
        detail(isHidden: true),
        detail(cryUrl: null),
      ];

      // Act & Assert
      for (final other in others) {
        expect(other, isNot(detail()));
      }
    });
  });

  group('PokedexEntry', () {
    test('compares by value', () {
      // Act & Assert
      expect(entry(), entry());
    });

    test('differs when any of its data differs', () {
      // Arrange
      final others = [
        entry(languageCode: 'en'),
        entry(name: 'Raichu'),
        entry(genus: null),
        entry(description: null),
        entry(abilityName: 'Static'),
      ];

      // Act & Assert
      for (final other in others) {
        expect(other, isNot(entry()));
      }
    });
  });
}
