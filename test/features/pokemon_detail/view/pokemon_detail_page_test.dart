import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokemon_detail_content.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../helpers/helpers.dart';

void main() {
  late MockPokemonDetailCubit detailCubit;

  Future<void> pumpView(
    WidgetTester tester,
    PokemonDetailState state, {
    TestDependencies? dependencies,
    bool isTwoPane = false,
  }) {
    whenListen(
      detailCubit,
      const Stream<PokemonDetailState>.empty(),
      initialState: state,
    );
    return tester.pumpApp(
      ListDetailScope(
        isTwoPane: isTwoPane,
        child: BlocProvider<PokemonDetailCubit>.value(
          value: detailCubit,
          child: const PokemonDetailView(id: 25),
        ),
      ),
      dependencies: dependencies,
    );
  }

  setUp(() {
    detailCubit = MockPokemonDetailCubit();
    when(() => detailCubit.load()).thenAnswer((_) async {});
  });

  group('PokemonDetailPage', () {
    testWidgets('loads the detail of its Pokémon', (tester) async {
      // Arrange
      final repository = MockPokemonRepository();
      when(() => repository.getDetail(id: 25))
          .thenAnswer((_) => Stream.value(Right(detail(25))));

      // Act
      await tester.pumpApp(
        const PokemonDetailPage(id: 25),
        dependencies: TestDependencies(pokemonRepository: repository),
      );
      await tester.pump();

      // Assert
      expect(find.byType(PokemonDetailContent), findsOneWidget);
      verify(() => repository.getDetail(id: 25)).called(1);
    });
  });

  group('PokemonDetailView', () {
    testWidgets('shows a spinner titled with the number while loading', (
      tester,
    ) async {
      // Act
      await pumpView(tester, const PokemonDetailState(status: .loading));

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('#025'), findsOneWidget);
    });

    testWidgets('explains the failure and retries', (tester) async {
      // Arrange
      await pumpView(
        tester,
        const PokemonDetailState(status: .failure, failure: NotFoundFailure()),
      );

      // Act
      await tester.tap(find.text('Retry'));

      // Assert
      expect(find.text('This Pokémon could not be loaded'), findsOneWidget);
      verify(() => detailCubit.load()).called(1);
    });

    testWidgets('hides the back button beside the list', (tester) async {
      // Act
      await pumpView(
        tester,
        const PokemonDetailState(status: .loading),
        isTwoPane: true,
      );

      // Assert
      expect(
        tester.widget<AppBar>(find.byType(AppBar)).automaticallyImplyLeading,
        isFalse,
      );
    });

    testWidgets('shows the loaded detail and refreshes it', (tester) async {
      // Arrange
      when(() => detailCubit.refresh()).thenAnswer((_) async {});
      await pumpView(
        tester,
        PokemonDetailState(status: .success, detail: detail(25)),
      );

      // Act
      await tester
          .widget<PokemonDetailContent>(find.byType(PokemonDetailContent))
          .onRefresh();

      // Assert
      verify(() => detailCubit.refresh()).called(1);
    });

    testWidgets('tells when a favorite could not be saved', (tester) async {
      // Arrange
      final favorites = MockFavoritesCubit();
      final changes = StreamController<FavoritesState>();
      addTearDown(changes.close);
      whenListen(
        favorites,
        changes.stream,
        initialState: const FavoritesState(status: .success),
      );
      await pumpView(
        tester,
        PokemonDetailState(status: .success, detail: detail(25)),
        dependencies: TestDependencies(favoritesCubit: favorites),
      );

      // Act
      changes
        ..add(const FavoritesState(status: .success))
        ..add(
          const FavoritesState(status: .success, toggleFailure: CacheFailure()),
        );
      await tester.pump();

      // Assert
      expect(find.text('The favorite could not be saved.'), findsOneWidget);
    });
  });
}
