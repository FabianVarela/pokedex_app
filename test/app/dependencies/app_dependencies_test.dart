import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_app/app/dependencies/app_dependencies.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/pokedex_repository.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

class _MockPokedexStorage extends Mock implements PokedexStorage;

void main() {
  late _MockPokedexStorage storage;
  late BuildContext context;

  Future<void> pumpDependencies(WidgetTester tester) {
    return tester.pumpWidget(
      AppDependencies(
        openStorage: () => storage,
        child: Builder(
          builder: (builderContext) {
            context = builderContext;
            return const SizedBox();
          },
        ),
      ),
    );
  }

  setUp(() {
    storage = _MockPokedexStorage();
    when(() => storage.close()).thenAnswer((_) async {});
  });

  group('AppDependencies', () {
    testWidgets('builds each layer from the one below it', (tester) async {
      // Arrange
      await pumpDependencies(tester);

      // Act
      final dependencies = [
        context.read<PokeApiClient>(),
        context.read<PokedexStorage>(),
        context.read<PokemonRepository>(),
        context.read<FavoritesRepository>(),
      ];

      // Assert
      expect(dependencies, [
        isA<PokeApiClient>(),
        storage,
        isA<CachedPokemonRepository>(),
        isA<LocalFavoritesRepository>(),
      ]);
    });

    testWidgets('closes the storage when it leaves the tree', (tester) async {
      // Arrange
      await pumpDependencies(tester);
      context.read<PokedexStorage>();

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      verify(() => storage.close()).called(1);
    });

    test('opens the storage of the app by default', () {
      // Act
      const dependencies = AppDependencies(child: SizedBox());

      // Assert
      expect(dependencies.openStorage, openPokedexStorage);
    });
  });
}
