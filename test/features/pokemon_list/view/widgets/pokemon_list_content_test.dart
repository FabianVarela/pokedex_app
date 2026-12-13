import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/offline_banner.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_grid_skeleton.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_list_content.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  late MockPokemonListCubit cubit;

  Future<void> pumpContent(WidgetTester tester, PokemonListState state) {
    whenListen(
      cubit,
      const Stream<PokemonListState>.empty(),
      initialState: state,
    );
    return tester.pumpApp(
      Scaffold(
        body: BlocProvider<PokemonListCubit>.value(
          value: cubit,
          child: const PokemonListContent(),
        ),
      ),
    );
  }

  PokemonListState loaded(List<int> ids, {Failure? refreshFailure}) {
    return PokemonListState(
      status: .success,
      items: page(ids).items,
      refreshFailure: refreshFailure,
    );
  }

  setUp(() {
    cubit = MockPokemonListCubit();
    when(() => cubit.load()).thenAnswer((_) async {});
    when(() => cubit.refresh()).thenAnswer((_) async {});
    when(() => cubit.loadMore()).thenAnswer((_) async {});
  });

  group('PokemonListContent', () {
    for (final status in [
      PokemonListStatus.initial,
      PokemonListStatus.loading,
    ]) {
      testWidgets('shows the skeleton while $status', (tester) async {
        // Act
        await pumpContent(tester, PokemonListState(status: status));

        // Assert
        expect(find.byType(PokemonGridSkeleton), findsOneWidget);
        expect(find.bySemanticsLabel('Loading Pokémon'), findsOneWidget);
      });
    }

    testWidgets('explains a failure and retries the load', (tester) async {
      // Arrange
      await pumpContent(
        tester,
        const PokemonListState(status: .failure, failure: NetworkFailure()),
      );

      // Act
      await tester.tap(find.text('Retry'));

      // Assert
      expect(find.text('The Pokédex could not be loaded'), findsOneWidget);
      expect(find.text('Check your connection and try again.'), findsOneWidget);
      verify(() => cubit.load()).called(1);
    });

    testWidgets('says there is nothing to show and refreshes', (tester) async {
      // Arrange
      await pumpContent(tester, const PokemonListState(status: .success));

      // Act
      await tester.tap(find.text('Retry'));

      // Assert
      expect(find.text('No Pokémon to show'), findsOneWidget);
      verify(() => cubit.refresh()).called(1);
    });

    testWidgets('shows a card for each Pokémon', (tester) async {
      // Act
      await pumpContent(tester, loaded([1, 2, 3]));

      // Assert
      expect(find.byType(PokemonCard), findsNWidgets(3));
      expect(find.text('Pokemon 1'), findsOneWidget);
      expect(find.byType(OfflineBanner), findsNothing);
    });

    testWidgets('warns when the Pokémon come from the device', (tester) async {
      // Act
      await pumpContent(
        tester,
        loaded([1], refreshFailure: const NetworkFailure()),
      );

      // Assert
      expect(
        find.text('No connection. Showing saved Pokémon.'),
        findsOneWidget,
      );
    });

    testWidgets('shows a spinner while the next page loads', (tester) async {
      // Act
      await pumpContent(
        tester,
        PokemonListState(
          status: .success,
          items: page([1]).items,
          isLoadingMore: true,
        ),
      );

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('explains why the next page failed and retries it', (
      tester,
    ) async {
      // Arrange
      await pumpContent(
        tester,
        PokemonListState(
          status: .success,
          items: page([1]).items,
          loadMoreFailure: const ServerFailure(statusCode: 500),
        ),
      );
      clearInteractions(cubit);

      // Act
      await tester.tap(find.text('Retry'));

      // Assert
      expect(
        find.textContaining('More Pokémon could not be loaded.'),
        findsOneWidget,
      );
      verify(() => cubit.loadMore()).called(1);
    });

    testWidgets('asks for the next page when the list is short', (
      tester,
    ) async {
      // Act
      await pumpContent(tester, loaded([1, 2]));
      await tester.pump();

      // Assert
      verify(() => cubit.loadMore()).called(greaterThan(0));
    });

    testWidgets('asks for the next page near the end of a long list', (
      tester,
    ) async {
      // Arrange
      await pumpContent(
        tester,
        loaded(List.generate(90, (index) => index + 1)),
      );
      await tester.pump();
      verifyNever(() => cubit.loadMore());

      // Act
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -20000));
      await tester.pump();

      // Assert
      verify(() => cubit.loadMore()).called(greaterThan(0));
    });

    testWidgets('refreshes when pulled down', (tester) async {
      // Arrange
      await pumpContent(
        tester,
        loaded(List.generate(90, (index) => index + 1)),
      );

      // Act
      await tester.fling(
        find.byType(CustomScrollView),
        const Offset(0, 400),
        1000,
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));

      // Assert
      verify(() => cubit.refresh()).called(1);
    });
  });
}
