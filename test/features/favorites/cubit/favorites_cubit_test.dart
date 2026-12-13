import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

import '../../../helpers/helpers.dart';

void main() {
  late MockFavoritesRepository repository;
  late StreamController<Either<Failure, List<PokemonSummary>>> favorites;

  void answerToggle(
    PokemonSummary pokemon,
    Either<Failure, void> result, {
    required bool isFavorite,
  }) {
    when(() => repository.setFavorite(pokemon, isFavorite: isFavorite))
        .thenAnswer((_) async => result);
  }

  setUp(() {
    repository = MockFavoritesRepository();
    favorites = StreamController();
    when(() => repository.watchFavorites()).thenAnswer((_) => favorites.stream);
  });

  tearDown(() => unawaited(favorites.close()));

  group('FavoritesCubit', () {
    test('starts loading with no favorites', () {
      // Act
      final state = FavoritesCubit(repository: repository).state;

      // Assert
      expect(state, const FavoritesState());
      expect(state.isFavorite(25), isFalse);
    });

    group('watch', () {
      blocTest<FavoritesCubit, FavoritesState>(
        'shows the favorites each time they change',
        // Arrange
        build: () => FavoritesCubit(repository: repository),
        // Act
        act: (cubit) async {
          cubit.watch();
          favorites
            ..add(const Right([]))
            ..add(Right([summary(25)]));
          await Future<void>.delayed(Duration.zero);
        },
        // Assert
        expect: () => [
          const FavoritesState(status: .success),
          FavoritesState(status: .success, favorites: [summary(25)]),
        ],
        verify: (cubit) => expect(cubit.state.isFavorite(25), isTrue),
      );

      blocTest<FavoritesCubit, FavoritesState>(
        'keeps the last favorites when the storage fails',
        // Arrange
        build: () => FavoritesCubit(repository: repository),
        seed: () => FavoritesState(status: .success, favorites: [summary(1)]),
        // Act
        act: (cubit) async {
          cubit.watch();
          favorites.add(const Left(CacheFailure()));
          await Future<void>.delayed(Duration.zero);
        },
        // Assert
        expect: () => [
          FavoritesState(status: .failure, favorites: [summary(1)]),
        ],
      );

      blocTest<FavoritesCubit, FavoritesState>(
        'replaces the previous subscription when called again',
        // Arrange
        setUp: () {
          final streams = [favorites.stream, const Stream<Never>.empty()];
          when(() => repository.watchFavorites())
              .thenAnswer((_) => streams.removeAt(0));
        },
        build: () => FavoritesCubit(repository: repository),
        // Act
        act: (cubit) {
          cubit
            ..watch()
            ..watch();
        },
        // Assert
        verify: (_) {
          verify(() => repository.watchFavorites()).called(2);
          expect(favorites.hasListener, isFalse);
        },
      );
    });

    group('toggle', () {
      blocTest<FavoritesCubit, FavoritesState>(
        'adds a Pokémon that is not a favorite',
        // Arrange
        setUp: () =>
            answerToggle(summary(25), const Right(null), isFavorite: true),
        build: () => FavoritesCubit(repository: repository),
        // Act
        act: (cubit) => cubit.toggle(summary(25)),
        // Assert
        expect: () => <FavoritesState>[],
        verify: (_) =>
            verify(() => repository.setFavorite(summary(25), isFavorite: true))
                .called(1),
      );

      blocTest<FavoritesCubit, FavoritesState>(
        'removes a Pokémon that is a favorite',
        // Arrange
        setUp: () =>
            answerToggle(summary(25), const Right(null), isFavorite: false),
        build: () => FavoritesCubit(repository: repository),
        seed: () => FavoritesState(status: .success, favorites: [summary(25)]),
        // Act
        act: (cubit) => cubit.toggle(summary(25)),
        // Assert
        verify: (_) =>
            verify(() => repository.setFavorite(summary(25), isFavorite: false))
                .called(1),
      );

      blocTest<FavoritesCubit, FavoritesState>(
        'reports a failed change once',
        // Arrange
        setUp: () => answerToggle(
          summary(25),
          const Left(CacheFailure()),
          isFavorite: true,
        ),
        build: () => FavoritesCubit(repository: repository),
        seed: () => const FavoritesState(status: .success),
        // Act
        act: (cubit) => cubit.toggle(summary(25)),
        // Assert
        expect: () => [
          const FavoritesState(status: .success, toggleFailure: CacheFailure()),
          const FavoritesState(status: .success),
        ],
      );

      test('stays quiet when it closes before the change ends', () async {
        // Arrange
        final change = Completer<Either<Failure, void>>();
        when(() => repository.setFavorite(summary(25), isFavorite: true))
            .thenAnswer((_) => change.future);
        final cubit = FavoritesCubit(repository: repository);
        final toggling = cubit.toggle(summary(25));
        await cubit.close();

        // Act
        change.complete(const Left(CacheFailure()));
        await toggling;

        // Assert
        expect(cubit.state, const FavoritesState());
      });
    });

    test('stops watching once closed', () async {
      // Arrange
      final cubit = FavoritesCubit(repository: repository)..watch();

      // Act
      await cubit.close();

      // Assert
      expect(favorites.hasListener, isFalse);
    });
  });
}
