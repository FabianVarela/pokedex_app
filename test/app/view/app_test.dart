import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/app.dart';
import 'package:pokedex_app/app/dependencies/app_dependencies.dart';
import 'package:pokedex_app/counter/counter.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/theme/theme.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

import '../../helpers/helpers.dart';

void main() {
  late MockPokemonRepository pokemonRepository;
  late MockFavoritesRepository favoritesRepository;

  Future<void> pumpAppView(WidgetTester tester) {
    return tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<PokemonRepository>.value(value: pokemonRepository),
          RepositoryProvider<FavoritesRepository>.value(
            value: favoritesRepository,
          ),
        ],
        child: const AppView(),
      ),
    );
  }

  setUp(() {
    pokemonRepository = MockPokemonRepository();
    favoritesRepository = MockFavoritesRepository();
    when(() => favoritesRepository.watchFavorites())
        .thenAnswer((_) => const Stream.empty());
  });

  group('App', () {
    testWidgets('puts the dependencies above the app', (tester) async {
      // Act
      await tester.pumpWidget(const App());

      // Assert
      expect(
        find.descendant(
          of: find.byType(AppDependencies),
          matching: find.byType(AppView),
        ),
        findsOneWidget,
      );
    });
  });

  group('AppView', () {
    testWidgets('creates the app wide cubits from the repositories', (
      tester,
    ) async {
      // Act
      await pumpAppView(tester);

      // Assert
      final context = tester.element(find.byType(CounterPage));
      expect(context.read<FavoritesCubit>(), isA<FavoritesCubit>());
      verify(() => favoritesRepository.watchFavorites()).called(1);
    });

    testWidgets('follows the theme mode of the ThemeCubit', (tester) async {
      // Arrange
      await pumpAppView(tester);
      final context = tester.element(find.byType(CounterPage));
      final systemMode = tester
          .widget<MaterialApp>(find.byType(MaterialApp))
          .themeMode;

      // Act
      context.read<ThemeCubit>().toggle(.light);
      await tester.pump();

      // Assert
      expect(systemMode, ThemeMode.system);
      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.dark,
      );
    });
  });
}
