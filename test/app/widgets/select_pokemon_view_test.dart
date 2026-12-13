import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/widgets/select_pokemon_view.dart';

import '../../helpers/helpers.dart';

void main() {
  group('SelectPokemonView', () {
    testWidgets('asks to pick a Pokémon', (tester) async {
      // Act
      await tester.pumpApp(const SelectPokemonView());

      // Assert
      expect(find.text('Select a Pokémon'), findsOneWidget);
      expect(find.text('Its details will show here.'), findsOneWidget);
    });
  });
}
