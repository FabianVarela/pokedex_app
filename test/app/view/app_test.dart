import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/app.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/dependencies/app_dependencies.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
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
          RepositoryProvider<BaseCacheManager>.value(value: MockCacheManager()),
        ],
        child: const AppView(),
      ),
    );
  }

  setUp(() {
    initHydratedStorage();
    pokemonRepository = MockPokemonRepository();
    favoritesRepository = MockFavoritesRepository();
    when(() => pokemonRepository.getPage(offset: 0, limit: 30))
        .thenAnswer((_) => const Stream.empty());
    when(() => favoritesRepository.watchFavorites())
        .thenAnswer((_) => const Stream.empty());
  });

  group('App', () {
    testWidgets('puts the dependencies above the app', (tester) async {
      // Arrange
      late Widget built;

      // Act
      await tester.pumpWidget(
        Builder(
          builder: (context) {
            built = const App().build(context);
            return const SizedBox();
          },
        ),
      );

      // Assert
      expect(
        built,
        isA<AppDependencies>().having(
          (dependencies) => dependencies.child,
          'child',
          isA<AppView>(),
        ),
      );
    });
  });

  group('AppView', () {
    testWidgets('opens the list with the app wide cubits', (tester) async {
      // Act
      await pumpAppView(tester);

      // Assert
      final context = tester.element(find.byType(PokemonListView));
      expect(context.read<FavoritesCubit>(), isA<FavoritesCubit>());
      verify(() => favoritesRepository.watchFavorites()).called(1);
    });

    testWidgets('follows the theme mode of the ThemeCubit', (tester) async {
      // Arrange
      await pumpAppView(tester);
      final context = tester.element(find.byType(PokemonListView));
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

    testWidgets('follows the language of the LanguageCubit', (tester) async {
      // Arrange
      await pumpAppView(tester);
      final context = tester.element(find.byType(PokemonListView));
      final systemLocale = tester
          .widget<MaterialApp>(find.byType(MaterialApp))
          .locale;

      // Act
      context.read<LanguageCubit>().select(.spanish);
      await tester.pump();

      // Assert
      expect(systemLocale, isNull);
      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).locale,
        const Locale('es'),
      );
    });
  });
}
