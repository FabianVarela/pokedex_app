import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';

import '../../../helpers/helpers.dart';

void main() {
  group('PokemonListPage', () {
    testWidgets(
      'provides the list cubits, loads the first page and shows the list',
      (tester) async {
        // Arrange
        final repository = MockPokemonRepository();
        when(() => repository.getPage(offset: 0, limit: 30))
            .thenAnswer((_) => const Stream.empty());

        // Act
        await tester.pumpApp(
          const PokemonListPage(),
          dependencies: TestDependencies(pokemonRepository: repository),
        );

        // Assert
        final context = tester.element(find.byType(PokemonListView));
        expect(context.read<PokemonListCubit>(), isNotNull);
        expect(context.read<SearchCubit>(), isNotNull);
        verify(() => repository.getPage(offset: 0, limit: 30)).called(1);
      },
    );
  });
}
