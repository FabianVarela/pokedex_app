import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/widgets/language_menu_button.dart';
import 'package:pokedex_app/app/widgets/theme_toggle_button.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokedex_app_bar.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  late MockSearchCubit searchCubit;
  late MockThemeCubit themeCubit;
  late MockPokemonListCubit listCubit;

  PokedexLight? findLit(WidgetTester tester) {
    return tester.widget<StatusLights>(find.byType(StatusLights)).lit;
  }

  Future<void> pumpAppBar(WidgetTester tester, {required bool isCompact}) {
    return tester.pumpApp(
      MultiBlocProvider(
        providers: [
          BlocProvider<SearchCubit>.value(value: searchCubit),
          BlocProvider<PokemonListCubit>.value(value: listCubit),
        ],
        child: Scaffold(appBar: PokedexAppBar(isCompact: isCompact)),
      ),
      dependencies: TestDependencies(themeCubit: themeCubit),
    );
  }

  setUp(() {
    searchCubit = MockSearchCubit();
    when(() => searchCubit.search(any())).thenAnswer((_) async {});
    listCubit = MockPokemonListCubit();
    when(() => listCubit.refresh()).thenAnswer((_) async {});
    whenListen(
      listCubit,
      const Stream<PokemonListState>.empty(),
      initialState: const PokemonListState(),
    );
    themeCubit = MockThemeCubit();
    whenListen(
      themeCubit,
      const Stream<ThemeMode>.empty(),
      initialState: ThemeMode.system,
    );
  });

  group('PokedexAppBar', () {
    testWidgets('puts the search below the title on compact windows', (
      tester,
    ) async {
      // Act
      await pumpAppBar(tester, isCompact: true);

      // Assert
      expect(find.text('Pokédex'), findsOneWidget);
      expect(
        tester.getTopLeft(find.byType(PokemonSearchBar)).dy,
        greaterThan(tester.getBottomLeft(find.text('Pokédex')).dy),
      );
      expect(
        const PokedexAppBar(isCompact: true).preferredSize.height,
        kToolbarHeight + 64,
      );
    });

    testWidgets('puts the search beside the title on wider windows', (
      tester,
    ) async {
      // Act
      await pumpAppBar(tester, isCompact: false);

      // Assert
      expect(
        tester.getTopLeft(find.byType(PokemonSearchBar)).dx,
        greaterThan(tester.getTopRight(find.text('Pokédex')).dx),
      );
      expect(
        const PokedexAppBar(isCompact: false).preferredSize.height,
        kToolbarHeight,
      );
    });

    testWidgets('searches what is typed', (tester) async {
      // Arrange
      await pumpAppBar(tester, isCompact: true);

      // Act
      await tester.enterText(find.byType(TextField), 'pika');

      // Assert
      verify(() => searchCubit.search('pika')).called(1);
    });

    testWidgets('offers to change the language and the theme', (tester) async {
      // Act
      await pumpAppBar(tester, isCompact: true);

      // Assert
      expect(find.byType(LanguageMenuButton), findsOneWidget);
      expect(find.byType(ThemeToggleButton), findsOneWidget);
    });

    testWidgets('refreshes the list with a click on the web and desktop', (
      tester,
    ) async {
      // Arrange
      await pumpAppBar(tester, isCompact: false);

      // Act
      await tester.tap(find.byTooltip('Refresh'));

      // Assert
      verify(() => listCubit.refresh()).called(1);
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

    testWidgets('shows the lens and every light off before loading', (
      tester,
    ) async {
      // Act
      await pumpAppBar(tester, isCompact: true);

      // Assert
      expect(find.byType(PokedexLens), findsOneWidget);
      expect(findLit(tester), isNull);
    });

    final lights = {
      'yellow while the list loads': (
        const PokemonListState(status: .loading),
        PokedexLight.yellow,
      ),
      'yellow while a page loads': (
        const PokemonListState(status: .success, isLoadingMore: true),
        PokedexLight.yellow,
      ),
      'red when the list fails': (
        const PokemonListState(status: .failure),
        PokedexLight.red,
      ),
      'red while it shows stored data': (
        const PokemonListState(
          status: .success,
          refreshFailure: NetworkFailure(),
        ),
        PokedexLight.red,
      ),
      'green once the list is up to date': (
        const PokemonListState(status: .success),
        PokedexLight.green,
      ),
    };

    for (final MapEntry(key: name, value: (state, light)) in lights.entries) {
      testWidgets('turns on the $name', (tester) async {
        // Arrange
        whenListen(
          listCubit,
          const Stream<PokemonListState>.empty(),
          initialState: state,
        );

        // Act
        await pumpAppBar(tester, isCompact: true);

        // Assert
        expect(findLit(tester), light);
      });
    }
  });
}
