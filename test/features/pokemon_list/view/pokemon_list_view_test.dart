import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/widgets/pane_media_query.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokedex_app_bar.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_list_content.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/search_results.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../helpers/helpers.dart';

void main() {
  late MockPokemonListCubit listCubit;
  late MockSearchCubit searchCubit;

  Widget withCubits(Widget child) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PokemonListCubit>.value(value: listCubit),
        BlocProvider<SearchCubit>.value(value: searchCubit),
      ],
      child: child,
    );
  }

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
    return tester.pumpApp(withCubits(const PokemonListView()), size: size);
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

  group('PokemonListView', () {
    testWidgets('shows every Pokémon while not searching', (tester) async {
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

    testWidgets('uses the compact header only on phones', (tester) async {
      // Arrange
      await pumpView(tester);
      final compact = tester.widget<PokedexAppBar>(find.byType(PokedexAppBar));

      // Act
      await pumpView(tester, size: const Size(700, 700));

      // Assert
      expect(compact.isCompact, isTrue);
      expect(
        tester.widget<PokedexAppBar>(find.byType(PokedexAppBar)).isCompact,
        isFalse,
      );
    });

    testWidgets('lays the header out by the size of its pane', (tester) async {
      // Arrange
      whenListen(
        searchCubit,
        const Stream<SearchState>.empty(),
        initialState: const SearchState(),
      );

      // Act
      await tester.pumpApp(
        Row(
          children: [
            SizedBox(
              width: 380,
              child: PaneMediaQuery(child: withCubits(const PokemonListView())),
            ),
          ],
        ),
        size: const Size(1280, 800),
      );

      // Assert
      expect(
        tester.widget<PokedexAppBar>(find.byType(PokedexAppBar)).isCompact,
        isTrue,
      );
    });
  });
}
