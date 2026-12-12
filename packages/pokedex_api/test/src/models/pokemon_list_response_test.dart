import 'package:pokedex_api/pokedex_api.dart';
import 'package:test/test.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('PokemonListResponse.fromJson', () {
    test('reads the count and the results', () {
      expect(
        PokemonListResponse.fromJson(Fixtures.pokemonList()),
        const PokemonListResponse(
          count: 1351,
          hasNext: true,
          results: [
            NamedResource(id: 1, name: 'bulbasaur'),
            NamedResource(id: 2, name: 'ivysaur'),
          ],
        ),
      );
    });

    test('has no next page when next is null', () {
      expect(
        PokemonListResponse.fromJson(Fixtures.pokemonList(next: null)).hasNext,
        isFalse,
      );
    });

    test('throws a FormatException when a field is missing', () {
      final json = Fixtures.pokemonList()..remove('results');

      expect(() => PokemonListResponse.fromJson(json), throwsFormatException);
    });

    test('throws a FormatException when a result is invalid', () {
      final json = Fixtures.pokemonList()
        ..['results'] = [
          {'name': 'missingno'},
        ];

      expect(() => PokemonListResponse.fromJson(json), throwsFormatException);
    });
  });
}
