import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/search_cubit.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

import '../../../helpers/helpers.dart';

void main() {
  late MockPokemonRepository repository;

  setUp(() => repository = MockPokemonRepository());

  group('SearchCubit', () {
    test('starts idle', () {
      // Act
      final state = SearchCubit(repository: repository).state;

      // Assert
      expect(state, const SearchState());
    });

    blocTest<SearchCubit, SearchState>(
      'shows the stored Pokémon that match the trimmed query',
      // Arrange
      setUp: () {
        when(() => repository.searchStored('pika'))
            .thenAnswer((_) async => Right([summary(25)]));
      },
      build: () => SearchCubit(repository: repository),
      // Act
      act: (cubit) => cubit.search('  pika '),
      // Assert
      expect: () => [
        const SearchState(status: .loading, query: 'pika'),
        SearchState(status: .success, query: 'pika', results: [summary(25)]),
      ],
    );

    blocTest<SearchCubit, SearchState>(
      'keeps the previous results visible while searching',
      // Arrange
      setUp: () {
        when(() => repository.searchStored('pikac'))
            .thenAnswer((_) async => Right([summary(25)]));
      },
      build: () => SearchCubit(repository: repository),
      seed: () => SearchState(
        status: .success,
        query: 'pika',
        results: [summary(25), summary(172)],
      ),
      // Act
      act: (cubit) => cubit.search('pikac'),
      // Assert
      expect: () => [
        SearchState(
          status: .loading,
          query: 'pikac',
          results: [summary(25), summary(172)],
        ),
        SearchState(status: .success, query: 'pikac', results: [summary(25)]),
      ],
    );

    blocTest<SearchCubit, SearchState>(
      'reports why the search failed',
      // Arrange
      setUp: () {
        when(() => repository.searchStored('pika'))
            .thenAnswer((_) async => const Left(CacheFailure()));
      },
      build: () => SearchCubit(repository: repository),
      // Act
      act: (cubit) => cubit.search('pika'),
      // Assert
      expect: () => [
        const SearchState(status: .loading, query: 'pika'),
        const SearchState(
          status: .failure,
          query: 'pika',
          failure: CacheFailure(),
        ),
      ],
    );

    blocTest<SearchCubit, SearchState>(
      'clears the search when the query is empty',
      // Arrange
      build: () => SearchCubit(repository: repository),
      seed: () =>
          SearchState(status: .success, query: 'pika', results: [summary(25)]),
      // Act
      act: (cubit) => cubit.search('   '),
      // Assert
      expect: () => [const SearchState()],
      verify: (_) => verifyNever(() => repository.searchStored(any())),
    );

    blocTest<SearchCubit, SearchState>(
      'drops the results of an older query',
      // Arrange
      setUp: () {
        final older = Completer<Either<Failure, List<PokemonSummary>>>();
        when(() => repository.searchStored('pi'))
            .thenAnswer((_) => older.future);
        when(() => repository.searchStored('pika')).thenAnswer((_) async {
          older.complete(Right([summary(1)]));
          return Right([summary(25)]);
        });
      },
      build: () => SearchCubit(repository: repository),
      // Act
      act: (cubit) async {
        final first = cubit.search('pi');
        await cubit.search('pika');
        await first;
      },
      // Assert
      expect: () => [
        const SearchState(status: .loading, query: 'pi'),
        const SearchState(status: .loading, query: 'pika'),
        SearchState(status: .success, query: 'pika', results: [summary(25)]),
      ],
    );

    test('stays quiet when it closes before the results arrive', () async {
      // Arrange
      final results = Completer<Either<Failure, List<PokemonSummary>>>();
      when(() => repository.searchStored('pika'))
          .thenAnswer((_) => results.future);
      final cubit = SearchCubit(repository: repository);
      final searching = cubit.search('pika');
      await cubit.close();

      // Act
      results.complete(const Right([]));
      await searching;

      // Assert
      expect(cubit.state, const SearchState(status: .loading, query: 'pika'));
    });
  });
}
