import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/widgets/pokemon_grid.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  Future<void> pumpGrid(
    WidgetTester tester, {
    required Size size,
    int? selectedId,
    ValueChanged<PokemonSummary>? onPokemonTap,
  }) {
    final favorites = MockFavoritesCubit();
    whenListen(
      favorites,
      const Stream<FavoritesState>.empty(),
      initialState: FavoritesState(status: .success, favorites: [summary(2)]),
    );
    return tester.pumpApp(
      ListDetailScope(
        isTwoPane: true,
        selectedId: selectedId,
        child: CustomScrollView(
          slivers: [
            PokemonGrid(
              pokemon: page([1, 2]).items,
              onPokemonTap: onPokemonTap ?? (_) {},
            ),
          ],
        ),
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

    testWidgets('uses wider cards beyond phones', (tester) async {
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

    testWidgets('marks the Pokémon open beside the list', (tester) async {
      // Act
      await pumpGrid(tester, size: const Size(400, 800), selectedId: 2);

      // Assert
      final cards = tester.widgetList<PokemonCard>(find.byType(PokemonCard));
      expect([for (final card in cards) card.isSelected], [false, true]);
    });

    testWidgets('tells which Pokémon was tapped', (tester) async {
      // Arrange
      PokemonSummary? tapped;
      await pumpGrid(
        tester,
        size: const Size(400, 800),
        onPokemonTap: (pokemon) => tapped = pokemon,
      );

      // Act
      await tester.tap(find.byType(PokemonCard).last);

      // Assert
      expect(tapped?.id, 2);
    });
  });
}
