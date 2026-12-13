import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/search_cubit.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/search_results.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  late MockSearchCubit cubit;

  Future<void> pumpResults(WidgetTester tester, SearchState state) {
    whenListen(cubit, const Stream<SearchState>.empty(), initialState: state);
    return tester.pumpApp(
      Scaffold(
        body: BlocProvider<SearchCubit>.value(
          value: cubit,
          child: const SearchResults(),
        ),
      ),
    );
  }

  setUp(() => cubit = MockSearchCubit());

  group('SearchResults', () {
    testWidgets('shows a spinner while the first results load', (tester) async {
      // Act
      await pumpResults(
        tester,
        const SearchState(status: .loading, query: 'pika'),
      );

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('keeps the previous results while searching', (tester) async {
      // Act
      await pumpResults(
        tester,
        SearchState(status: .loading, query: 'pika', results: [summary(25)]),
      );

      // Assert
      expect(find.byType(PokemonCard), findsOneWidget);
    });

    testWidgets('shows the Pokémon found', (tester) async {
      // Act
      await pumpResults(
        tester,
        SearchState(
          status: .success,
          query: 'pokemon',
          results: [summary(1), summary(2)],
        ),
      );

      // Assert
      expect(find.byType(PokemonCard), findsNWidgets(2));
    });

    testWidgets('explains that only loaded Pokémon are searched', (
      tester,
    ) async {
      // Act
      await pumpResults(
        tester,
        const SearchState(status: .success, query: 'mew'),
      );

      // Assert
      expect(find.text('No results for "mew"'), findsOneWidget);
      expect(
        find.text(
          'The search only covers the Pokémon already loaded on this device.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('explains why the search failed', (tester) async {
      // Act
      await pumpResults(
        tester,
        const SearchState(
          status: .failure,
          query: 'mew',
          failure: CacheFailure(),
        ),
      );

      // Assert
      expect(find.text('The search failed'), findsOneWidget);
      expect(
        find.text('The data saved on this device could not be read.'),
        findsOneWidget,
      );
    });

    testWidgets('opens the detail of a result', (tester) async {
      // Arrange
      whenListen(
        cubit,
        const Stream<SearchState>.empty(),
        initialState: SearchState(
          status: .success,
          query: 'pika',
          results: [summary(25)],
        ),
      );
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => Scaffold(
              body: BlocProvider<SearchCubit>.value(
                value: cubit,
                child: const SearchResults(),
              ),
            ),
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
      await tester.pumpRouterApp(router);

      // Act
      await tester.tap(find.byType(PokemonCard));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('detail 25'), findsOneWidget);
    });
  });
}
