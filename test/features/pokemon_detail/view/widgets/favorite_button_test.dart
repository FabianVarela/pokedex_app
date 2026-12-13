import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/favorite_button.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  late MockFavoritesCubit favorites;

  Future<void> pumpButton(WidgetTester tester, FavoritesState state) {
    whenListen(
      favorites,
      const Stream<FavoritesState>.empty(),
      initialState: state,
    );
    return tester.pumpApp(
      Scaffold(
        body: FavoriteButton(pokemon: summary(25), color: Colors.black),
      ),
      dependencies: TestDependencies(favoritesCubit: favorites),
    );
  }

  setUp(() {
    favorites = MockFavoritesCubit();
    when(() => favorites.toggle(summary(25))).thenAnswer((_) async {});
  });

  group('FavoriteButton', () {
    testWidgets('offers to add a Pokémon that is not a favorite', (
      tester,
    ) async {
      // Act
      await pumpButton(tester, const FavoritesState(status: .success));

      // Assert
      expect(find.byTooltip('Add to favorites'), findsOneWidget);
      expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    });

    testWidgets('offers to remove a favorite', (tester) async {
      // Act
      await pumpButton(
        tester,
        FavoritesState(status: .success, favorites: [summary(25)]),
      );

      // Assert
      expect(find.byTooltip('Remove from favorites'), findsOneWidget);
      expect(find.byIcon(Icons.favorite), findsOneWidget);
    });

    testWidgets('toggles the favorite', (tester) async {
      // Arrange
      await pumpButton(tester, const FavoritesState(status: .success));

      // Act
      await tester.tap(find.byType(IconButton));

      // Assert
      verify(() => favorites.toggle(summary(25))).called(1);
    });
  });
}
