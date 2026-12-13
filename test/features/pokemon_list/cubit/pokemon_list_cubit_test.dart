import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

import '../../../helpers/helpers.dart';

void main() {
  const pageSize = 2;

  late MockPokemonRepository repository;
  late StreamController<Either<Failure, PokemonPage>> pending;

  void answerPage(
    int offset,
    List<Either<Failure, PokemonPage>> events, {
    bool forceRefresh = false,
  }) {
    when(
      () => repository.getPage(
        offset: offset,
        limit: pageSize,
        forceRefresh: forceRefresh,
      ),
    ).thenAnswer((_) => Stream.fromIterable(events));
  }

  void answerPageWith(
    int offset,
    Stream<Either<Failure, PokemonPage>> stream, {
    bool forceRefresh = false,
  }) {
    when(
      () => repository.getPage(
        offset: offset,
        limit: pageSize,
        forceRefresh: forceRefresh,
      ),
    ).thenAnswer((_) => stream);
  }

  PokemonListCubit buildCubit() {
    return PokemonListCubit(repository: repository, pageSize: pageSize);
  }

  setUp(() {
    repository = MockPokemonRepository();
    pending = StreamController();
  });

  tearDown(() => unawaited(pending.close()));

  group('PokemonListCubit', () {
    test('starts empty and ready to load', () {
      // Act
      final state = buildCubit().state;

      // Assert
      expect(state, const PokemonListState());
      expect(state.hasMore, isTrue);
      expect(state.isShowingStoredData, isFalse);
    });

    group('load', () {
      blocTest<PokemonListCubit, PokemonListState>(
        'shows the stored page and then the remote one',
        // Arrange
        setUp: () {
          answerPage(0, [
            Right(page([1, 2])),
            Right(PokemonPage(items: [summary(1, name: 'new')], hasMore: true)),
          ]);
        },
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(),
        // Assert
        expect: () => [
          const PokemonListState(status: .loading),
          PokemonListState(status: .success, items: page([1, 2]).items),
          PokemonListState(
            status: .success,
            items: [summary(1, name: 'new')],
          ),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'fails when nothing is stored and the API is out of reach',
        // Arrange
        setUp: () => answerPage(0, [const Left(NetworkFailure())]),
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(),
        // Assert
        expect: () => [
          const PokemonListState(status: .loading),
          const PokemonListState(status: .failure, failure: NetworkFailure()),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'keeps the stored page when the refresh fails',
        // Arrange
        setUp: () {
          answerPage(0, [
            Right(page([1, 2])),
            const Left(NetworkFailure()),
          ]);
        },
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(),
        // Assert
        expect: () => [
          const PokemonListState(status: .loading),
          PokemonListState(status: .success, items: page([1, 2]).items),
          PokemonListState(
            status: .success,
            items: page([1, 2]).items,
            refreshFailure: const NetworkFailure(),
          ),
        ],
        verify: (cubit) => expect(cubit.state.isShowingStoredData, isTrue),
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'shows an empty list when there are no Pokémon',
        // Arrange
        setUp: () {
          answerPage(0, [const Right(PokemonPage(items: [], hasMore: false))]);
        },
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(),
        // Assert
        expect: () => [
          const PokemonListState(status: .loading),
          const PokemonListState(status: .success, hasMore: false),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'does nothing when the list is already loaded',
        // Arrange
        build: buildCubit,
        seed: () => PokemonListState(status: .success, items: page([1]).items),
        // Act
        act: (cubit) => cubit.load(),
        // Assert
        expect: () => <PokemonListState>[],
        verify: (_) => verifyNever(
          () => repository.getPage(
            offset: any(named: 'offset'),
            limit: any(named: 'limit'),
            forceRefresh: any(named: 'forceRefresh'),
          ),
        ),
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'retries after a failure',
        // Arrange
        setUp: () => answerPage(0, [
          Right(page([1, 2])),
        ]),
        build: buildCubit,
        seed: () =>
            const PokemonListState(status: .failure, failure: NetworkFailure()),
        // Act
        act: (cubit) => cubit.load(),
        // Assert
        expect: () => [
          const PokemonListState(status: .loading),
          PokemonListState(status: .success, items: page([1, 2]).items),
        ],
      );
    });

    group('loadMore', () {
      blocTest<PokemonListCubit, PokemonListState>(
        'appends the next page',
        // Arrange
        setUp: () => answerPage(2, [
          Right(page([3], hasMore: false)),
        ]),
        build: buildCubit,
        seed: () =>
            PokemonListState(status: .success, items: page([1, 2]).items),
        // Act
        act: (cubit) => cubit.loadMore(),
        // Assert
        expect: () => [
          PokemonListState(
            status: .success,
            items: page([1, 2]).items,
            isLoadingMore: true,
          ),
          PokemonListState(
            status: .success,
            items: page([1, 2, 3]).items,
            hasMore: false,
          ),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'keeps the items and reports why the next page failed',
        // Arrange
        setUp: () =>
            answerPage(2, [const Left(ServerFailure(statusCode: 500))]),
        build: buildCubit,
        seed: () =>
            PokemonListState(status: .success, items: page([1, 2]).items),
        // Act
        act: (cubit) => cubit.loadMore(),
        // Assert
        expect: () => [
          PokemonListState(
            status: .success,
            items: page([1, 2]).items,
            isLoadingMore: true,
          ),
          PokemonListState(
            status: .success,
            items: page([1, 2]).items,
            loadMoreFailure: const ServerFailure(statusCode: 500),
          ),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'marks the stored next page as outdated when its refresh fails',
        // Arrange
        setUp: () {
          answerPage(2, [
            Right(page([3, 4])),
            const Left(NetworkFailure()),
          ]);
        },
        build: buildCubit,
        seed: () =>
            PokemonListState(status: .success, items: page([1, 2]).items),
        // Act
        act: (cubit) => cubit.loadMore(),
        // Assert
        skip: 2,
        expect: () => [
          PokemonListState(
            status: .success,
            items: page([1, 2, 3, 4]).items,
            refreshFailure: const NetworkFailure(),
          ),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'stops loading when the page never arrives',
        // Arrange
        setUp: () => answerPage(2, []),
        build: buildCubit,
        seed: () =>
            PokemonListState(status: .success, items: page([1, 2]).items),
        // Act
        act: (cubit) => cubit.loadMore(),
        // Assert
        expect: () => [
          PokemonListState(
            status: .success,
            items: page([1, 2]).items,
            isLoadingMore: true,
          ),
          PokemonListState(status: .success, items: page([1, 2]).items),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'does nothing at the end of the list',
        // Arrange
        build: buildCubit,
        seed: () => PokemonListState(
          status: .success,
          items: page([1]).items,
          hasMore: false,
        ),
        // Act
        act: (cubit) => cubit.loadMore(),
        // Assert
        expect: () => <PokemonListState>[],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'does nothing while another page is loading',
        // Arrange
        build: buildCubit,
        seed: () => PokemonListState(
          status: .success,
          items: page([1, 2]).items,
          isLoadingMore: true,
        ),
        // Act
        act: (cubit) => cubit.loadMore(),
        // Assert
        expect: () => <PokemonListState>[],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'does nothing before the first page is loaded',
        // Arrange
        build: buildCubit,
        // Act
        act: (cubit) => cubit.loadMore(),
        // Assert
        expect: () => <PokemonListState>[],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'puts a late refresh of the first page in its place',
        // Arrange
        setUp: () {
          answerPageWith(0, pending.stream);
          answerPage(2, [
            Right(page([3, 4], hasMore: false)),
          ]);
        },
        build: buildCubit,
        // Act
        act: (cubit) async {
          unawaited(cubit.load());
          pending.add(Right(page([1, 2])));
          await Future<void>.delayed(Duration.zero);
          await cubit.loadMore();
          pending.add(
            Right(
              PokemonPage(
                items: [
                  summary(1, name: 'new'),
                  summary(2),
                ],
                hasMore: true,
              ),
            ),
          );
          await Future<void>.delayed(Duration.zero);
        },
        // Assert
        skip: 3,
        expect: () => [
          PokemonListState(
            status: .success,
            items: page([1, 2, 3, 4]).items,
            hasMore: false,
          ),
          PokemonListState(
            status: .success,
            items: [
              summary(1, name: 'new'),
              ...page([2, 3, 4]).items,
            ],
            hasMore: false,
          ),
        ],
      );
    });

    group('refresh', () {
      blocTest<PokemonListCubit, PokemonListState>(
        'replaces the list with the first page from the API',
        // Arrange
        setUp: () {
          answerPage(0, [
            Right(page([1, 2])),
          ], forceRefresh: true);
        },
        build: buildCubit,
        seed: () => PokemonListState(
          status: .success,
          items: page([1, 2, 3, 4]).items,
          refreshFailure: const NetworkFailure(),
        ),
        // Act
        act: (cubit) => cubit.refresh(),
        // Assert
        expect: () => [
          PokemonListState(status: .success, items: page([1, 2]).items),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'keeps the items when the API is out of reach',
        // Arrange
        setUp: () {
          answerPage(0, [const Left(NetworkFailure())], forceRefresh: true);
        },
        build: buildCubit,
        seed: () =>
            PokemonListState(status: .success, items: page([1, 2]).items),
        // Act
        act: (cubit) => cubit.refresh(),
        // Assert
        expect: () => [
          PokemonListState(
            status: .success,
            items: page([1, 2]).items,
            refreshFailure: const NetworkFailure(),
          ),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'shows the loading state when there is nothing to keep',
        // Arrange
        setUp: () {
          answerPage(0, [
            Right(page([1])),
          ], forceRefresh: true);
        },
        build: buildCubit,
        seed: () =>
            const PokemonListState(status: .failure, failure: NetworkFailure()),
        // Act
        act: (cubit) => cubit.refresh(),
        // Assert
        expect: () => [
          const PokemonListState(status: .loading),
          PokemonListState(status: .success, items: page([1]).items),
        ],
      );

      blocTest<PokemonListCubit, PokemonListState>(
        'drops what an earlier load brings late',
        // Arrange
        setUp: () {
          answerPageWith(0, pending.stream);
          answerPage(0, [
            Right(page([7])),
          ], forceRefresh: true);
        },
        build: buildCubit,
        // Act
        act: (cubit) async {
          unawaited(cubit.load());
          await cubit.refresh();
          pending.add(Right(page([1, 2])));
          await Future<void>.delayed(Duration.zero);
        },
        // Assert
        expect: () => [
          const PokemonListState(status: .loading),
          PokemonListState(status: .success, items: page([7]).items),
        ],
      );
    });

    test('stops emitting once closed', () async {
      // Arrange
      answerPageWith(0, pending.stream);
      final cubit = buildCubit();
      unawaited(cubit.load());
      await cubit.close();

      // Act
      pending.add(Right(page([1])));
      await Future<void>.delayed(Duration.zero);

      // Assert
      expect(cubit.state, const PokemonListState(status: .loading));
    });
  });
}
