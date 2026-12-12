import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/pokedex_repository.dart';

import '../../helpers/helpers.dart';

void main() {
  late MockPokedexStorage storage;
  late LocalFavoritesRepository repository;

  setUpAll(registerStorageFallbacks);

  setUp(() {
    storage = MockPokedexStorage();
    repository = LocalFavoritesRepository(storage: storage);
  });

  group('watchFavorites', () {
    test('maps each list of favorites to the domain', () async {
      // Arrange
      when(() => storage.watchFavorites()).thenAnswer(
        (_) => Stream.fromIterable([
          [],
          [storedPokemon(25)],
        ]),
      );

      // Act
      final events = await repository.watchFavorites().toList();

      // Assert
      expect(events, [
        const Right<Failure, List<PokemonSummary>>([]),
        Right<Failure, List<PokemonSummary>>([summary(25)]),
      ]);
    });

    test('emits a cache failure when the storage fails', () async {
      // Arrange
      when(() => storage.watchFavorites())
          .thenAnswer((_) => Stream.error(Exception('disk error')));

      // Act
      final events = await repository.watchFavorites().toList();

      // Assert
      expect(events, [
        const Left<Failure, List<PokemonSummary>>(CacheFailure()),
      ]);
    });
  });

  group('setFavorite', () {
    test('adds the pokemon when it becomes a favorite', () async {
      // Arrange
      when(() => storage.addFavorite(any())).thenAnswer((_) async {});

      // Act
      final result = await repository.setFavorite(
        summary(25),
        isFavorite: true,
      );

      // Assert
      expect(result, const Right<Failure, void>(null));
      verify(() => storage.addFavorite(storedPokemon(25))).called(1);
    });

    test('removes the pokemon when it stops being a favorite', () async {
      // Arrange
      when(() => storage.removeFavorite(any())).thenAnswer((_) async {});

      // Act
      final result = await repository.setFavorite(
        summary(25),
        isFavorite: false,
      );

      // Assert
      expect(result, const Right<Failure, void>(null));
      verify(() => storage.removeFavorite(25)).called(1);
    });

    test('returns a cache failure when the storage fails', () async {
      // Arrange
      when(() => storage.addFavorite(any())).thenThrow(Exception('disk error'));

      // Act
      final result = await repository.setFavorite(
        summary(25),
        isFavorite: true,
      );

      // Assert
      expect(result, const Left<Failure, void>(CacheFailure()));
    });
  });
}
