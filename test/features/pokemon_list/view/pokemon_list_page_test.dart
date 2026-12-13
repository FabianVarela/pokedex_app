import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokedex_app_bar.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_list_content.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/search_results.dart';
import 'package:pokedex_app/features/search/search.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../helpers/helpers.dart';

void main() {
  late MockPokemonListCubit listCubit;
  late MockSearchCubit searchCubit;

  Future<void> pumpView(
    WidgetTester tester, {
    SearchState search = const SearchState(),
    Size size = const Size(400, 800),
  }) {
    whenListen(
      searchCubit,
      const Stream<SearchState>.empty(),
      initialState: search,
    );
    return tester.pumpApp(
      MultiBlocProvider(
        providers: [
          BlocProvider<PokemonListCubit>.value(value: listCubit),
          BlocProvider<SearchCubit>.value(value: searchCubit),
        ],
        child: const PokemonListView(),
      ),
      size: size,
    );
  }

  setUp(() {
    listCubit = MockPokemonListCubit();
    whenListen(
      listCubit,
      const Stream<PokemonListState>.empty(),
      initialState: const PokemonListState(status: .loading),
    );
    searchCubit = MockSearchCubit();
  });

  group('PokemonListPage', () {
    testWidgets('loads the first page', (tester) async {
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
      expect(find.byType(PokemonListView), findsOneWidget);
      verify(() => repository.getPage(offset: 0, limit: 30)).called(1);
    });
  });

  group('PokemonListView', () {
    testWidgets('shows the list while not searching', (tester) async {
      // Act
      await pumpView(tester);

      // Assert
      expect(find.byType(PokemonListContent), findsOneWidget);
      expect(find.byType(SearchResults), findsNothing);
    });

    testWidgets('shows the results while searching', (tester) async {
      // Act
      await pumpView(
        tester,
        search: const SearchState(status: .loading, query: 'pika'),
      );

      // Assert
      expect(find.byType(SearchResults), findsOneWidget);
      expect(find.byType(PokemonListContent), findsNothing);
    });

    testWidgets('uses the compact header only on compact windows', (
      tester,
    ) async {
      // Arrange
      await pumpView(tester);
      final compact = tester.widget<PokedexAppBar>(find.byType(PokedexAppBar));

      // Act
      await pumpView(tester, size: const Size(900, 700));

      // Assert
      expect(compact.isCompact, isTrue);
      expect(
        tester.widget<PokedexAppBar>(find.byType(PokedexAppBar)).isCompact,
        isFalse,
      );
    });
  });
}
