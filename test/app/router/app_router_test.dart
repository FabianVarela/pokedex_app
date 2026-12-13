import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/router/app_router.dart';
import 'package:pokedex_app/app/view/not_found_page.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';

import '../../helpers/helpers.dart';

void main() {
  late MockPokemonRepository repository;

  setUp(() {
    repository = MockPokemonRepository();
    when(() => repository.getPage(offset: 0, limit: 30))
        .thenAnswer((_) => const Stream.empty());
  });

  group('AppRouter', () {
    testWidgets('opens the list at the root', (tester) async {
      // Act
      await tester.pumpRouterApp(
        AppRouter.create(),
        dependencies: TestDependencies(pokemonRepository: repository),
      );

      // Assert
      expect(find.byType(PokemonListPage), findsOneWidget);
    });

    testWidgets('shows the not found page for an unknown address', (
      tester,
    ) async {
      // Act
      await tester.pumpRouterApp(
        AppRouter.create(initialLocation: '/missingno'),
        dependencies: TestDependencies(pokemonRepository: repository),
      );

      // Assert
      expect(find.byType(NotFoundPage), findsOneWidget);
      expect(find.text('Page not found'), findsOneWidget);
    });

    testWidgets('goes back to the list from the not found page', (
      tester,
    ) async {
      // Arrange
      await tester.pumpRouterApp(
        AppRouter.create(initialLocation: '/missingno'),
        dependencies: TestDependencies(pokemonRepository: repository),
      );

      // Act
      await tester.tap(find.text('Go to the Pokédex'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      // Assert
      expect(find.byType(PokemonListPage), findsOneWidget);
    });
  });
}
