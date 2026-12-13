import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_grid.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  Future<void> pumpGrid(WidgetTester tester, {required Size size}) {
    final favorites = MockFavoritesCubit();
    whenListen(
      favorites,
      const Stream<FavoritesState>.empty(),
      initialState: FavoritesState(status: .success, favorites: [summary(2)]),
    );
    return tester.pumpApp(
      CustomScrollView(
        slivers: [
          PokemonGrid(pokemon: page([1, 2]).items),
        ],
      ),
      dependencies: TestDependencies(favoritesCubit: favorites),
      size: size,
    );
  }

  group('PokemonGrid', () {
    testWidgets('marks the favorite Pokémon', (tester) async {
      // Act
      await pumpGrid(tester, size: const Size(400, 800));

      // Assert
      expect(find.byType(PokemonCard), findsNWidgets(2));
      expect(find.byKey(const Key('pokemonCard_favorite')), findsOneWidget);
      expect(find.byType(PokemonImage), findsNWidgets(2));
    });

    testWidgets('uses wider cards from the medium window class up', (
      tester,
    ) async {
      // Arrange
      await pumpGrid(tester, size: const Size(400, 800));
      final compactWidth = tester.getSize(find.byType(PokemonCard).first).width;

      // Act
      await pumpGrid(tester, size: const Size(700, 800));

      // Assert
      final mediumWidth = tester.getSize(find.byType(PokemonCard).first).width;
      expect(compactWidth, lessThanOrEqualTo(136));
      expect(mediumWidth, greaterThan(136));
    });
  });
}
