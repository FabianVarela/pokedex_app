import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_app/app/audio/audio.dart';
import 'package:pokedex_app/app/dependencies/app_dependencies.dart';
import 'package:pokedex_app/app/dependencies/cry_cache.dart';
import 'package:pokedex_app/app/dependencies/image_cache.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/pokedex_repository.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

import '../../helpers/helpers.dart';

class _MockPokedexStorage extends Mock implements PokedexStorage;

void main() {
  late _MockPokedexStorage storage;
  late MockCacheManager imageCache;
  late MockCacheManager cryCache;
  late BuildContext context;

  Future<void> pumpDependencies(WidgetTester tester) {
    return tester.pumpWidget(
      AppDependencies(
        openStorage: () => storage,
        createImageCache: () => imageCache,
        createCryCache: () => cryCache,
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
    imageCache = MockCacheManager();
    cryCache = MockCacheManager();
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
        context.read<BaseCacheManager>(),
        context.read<PokemonRepository>(),
        context.read<PokedexEntryRepository>(),
        context.read<FavoritesRepository>(),
        context.read<PokedexVoice>(),
        context.read<CryPlayer>(),
      ];

      // Assert
      expect(dependencies, [
        isA<PokeApiClient>(),
        storage,
        imageCache,
        isA<CachedPokemonRepository>(),
        isA<CachedPokedexEntryRepository>(),
        isA<LocalFavoritesRepository>(),
        isA<PokedexVoice>(),
        isA<CryPlayer>(),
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

    test('uses the storage and caches of the app by default', () {
      // Act
      const dependencies = AppDependencies(child: SizedBox());

      // Assert
      expect(dependencies.openStorage, openPokedexStorage);
      expect(dependencies.createImageCache, createPokemonImageCache);
      expect(dependencies.createCryCache, createPokemonCryCache);
    });
  });
}
