import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

import '../../helpers.dart';

void main() {
  group('models', () {
    test('compare by value', () {
      // Act & Assert
      expect(pokemon(1), pokemon(1));
      expect(pokemon(1), isNot(pokemon(2)));
      expect(
        StoredPage(items: [pokemon(1)], hasMore: true),
        isNot(StoredPage(items: [pokemon(1)], hasMore: false)),
      );
      expect(detail(), detail());
      expect(detail(), isNot(detail(baseExperience: null)));
      expect(detail(), isNot(detail(speciesId: null)));
      expect(detail(), isNot(detail(cryUrl: null)));
      expect(species(), species());
      expect(species(), isNot(species(genus: 'Pokémon Eléctrico')));
      expect(ability(), ability());
      expect(ability(), isNot(ability(name: 'lightning-rod')));
      expect(
        Cached(value: 1, fetchedAt: DateTime(2026)),
        isNot(Cached(value: 1, fetchedAt: DateTime(2025))),
      );
    });
  });
}
