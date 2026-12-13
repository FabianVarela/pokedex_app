import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/features/favorites/view/widgets/favorites_content.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  Future<void> pumpContent(WidgetTester tester, FavoritesState state) {
    final cubit = MockFavoritesCubit();
    whenListen(
      cubit,
      const Stream<FavoritesState>.empty(),
      initialState: state,
    );
    return tester.pumpApp(
      const Scaffold(body: FavoritesContent()),
      dependencies: TestDependencies(favoritesCubit: cubit),
    );
  }

  group('FavoritesContent', () {
    testWidgets('shows a spinner while the favorites load', (tester) async {
      // Act
      await pumpContent(tester, const FavoritesState());

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('explains when the favorites could not be read', (
      tester,
    ) async {
      // Act
      await pumpContent(tester, const FavoritesState(status: .failure));

      // Assert
      expect(find.text('The favorites could not be loaded'), findsOneWidget);
    });

    testWidgets('invites to add favorites when there are none', (tester) async {
      // Act
      await pumpContent(tester, const FavoritesState(status: .success));

      // Assert
      expect(find.text('No favorites yet'), findsOneWidget);
      expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    });

    testWidgets('shows the favorites in the grid', (tester) async {
      // Act
      await pumpContent(
        tester,
        FavoritesState(status: .success, favorites: [summary(1), summary(4)]),
      );

      // Assert
      expect(find.byType(PokemonCard), findsNWidgets(2));
    });

    testWidgets('keeps showing the favorites after a failure', (tester) async {
      // Act
      await pumpContent(
        tester,
        FavoritesState(
          status: .failure,
          favorites: [summary(1)],
          toggleFailure: const CacheFailure(),
        ),
      );

      // Assert
      expect(find.byType(PokemonCard), findsOneWidget);
    });

    testWidgets('opens the detail inside the favorites tab', (tester) async {
      // Arrange
      final cubit = MockFavoritesCubit();
      whenListen(
        cubit,
        const Stream<FavoritesState>.empty(),
        initialState: FavoritesState(status: .success, favorites: [summary(4)]),
      );
      final router = GoRouter(
        initialLocation: '/favorites',
        routes: [
          GoRoute(
            path: '/favorites',
            builder: (_, _) => const Scaffold(body: FavoritesContent()),
            routes: [
              GoRoute(
                path: 'pokemon/:id',
                builder: (_, state) =>
                    Text('detail ${state.pathParameters['id']}'),
              ),
            ],
          ),
        ],
      );
      await tester.pumpRouterApp(
        router,
        dependencies: TestDependencies(favoritesCubit: cubit),
      );

      // Act
      await tester.tap(find.byType(PokemonCard));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('detail 4'), findsOneWidget);
    });
  });
}
