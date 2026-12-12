import 'package:pokedex_api/pokedex_api.dart';
import 'package:test/test.dart';

void main() {
  group('PokeApiSprites', () {
    const base =
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon';

    test('builds the thumbnail URL from the id', () {
      // Act & Assert
      expect(PokeApiSprites.thumbnail(25), '$base/25.png');
    });

    test('builds the artwork URL from the id', () {
      // Act & Assert
      expect(PokeApiSprites.artwork(25), '$base/other/official-artwork/25.png');
    });
  });
}
