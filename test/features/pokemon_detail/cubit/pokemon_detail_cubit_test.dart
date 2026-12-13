import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

import '../../../helpers/helpers.dart';

void main() {
  late MockPokemonRepository repository;
  late StreamController<Either<Failure, PokemonDetail>> pending;

  void answerDetail(
    List<Either<Failure, PokemonDetail>> events, {
    bool forceRefresh = false,
  }) {
    when(() => repository.getDetail(id: 25, forceRefresh: forceRefresh))
        .thenAnswer((_) => Stream.fromIterable(events));
  }

  PokemonDetailCubit buildCubit() {
    return PokemonDetailCubit(repository: repository, id: 25);
  }

  setUp(() {
    repository = MockPokemonRepository();
    pending = StreamController();
  });

  tearDown(() => unawaited(pending.close()));

  group('PokemonDetailCubit', () {
    test('starts without a detail', () {
      // Act
      final cubit = buildCubit();

      // Assert
      expect(cubit.state, const PokemonDetailState());
      expect(cubit.id, 25);
      expect(cubit.state.isShowingStoredData, isFalse);
    });

    group('load', () {
      blocTest<PokemonDetailCubit, PokemonDetailState>(
        'shows the stored detail and then the remote one',
        // Arrange
        setUp: () => answerDetail([
          Right(detail(25)),
          Right(detail(25, heightInMeters: 0.5)),
        ]),
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(),
        // Assert
        expect: () => [
          const PokemonDetailState(status: .loading),
          PokemonDetailState(status: .success, detail: detail(25)),
          PokemonDetailState(
            status: .success,
            detail: detail(25, heightInMeters: 0.5),
          ),
        ],
      );

      blocTest<PokemonDetailCubit, PokemonDetailState>(
        'fails when nothing is stored and the API is out of reach',
        // Arrange
        setUp: () => answerDetail([const Left(NotFoundFailure())]),
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(),
        // Assert
        expect: () => [
          const PokemonDetailState(status: .loading),
          const PokemonDetailState(
            status: .failure,
            failure: NotFoundFailure(),
          ),
        ],
      );

      blocTest<PokemonDetailCubit, PokemonDetailState>(
        'keeps the stored detail when the refresh fails',
        // Arrange
        setUp: () =>
            answerDetail([Right(detail(25)), const Left(NetworkFailure())]),
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(),
        // Assert
        expect: () => [
          const PokemonDetailState(status: .loading),
          PokemonDetailState(status: .success, detail: detail(25)),
          PokemonDetailState(
            status: .success,
            detail: detail(25),
            refreshFailure: const NetworkFailure(),
          ),
        ],
        verify: (cubit) => expect(cubit.state.isShowingStoredData, isTrue),
      );
    });

    group('refresh', () {
      blocTest<PokemonDetailCubit, PokemonDetailState>(
        'asks the API again without hiding the detail',
        // Arrange
        setUp: () {
          answerDetail([
            Right(detail(25, heightInMeters: 0.5)),
          ], forceRefresh: true);
        },
        build: buildCubit,
        seed: () => PokemonDetailState(status: .success, detail: detail(25)),
        // Act
        act: (cubit) => cubit.refresh(),
        // Assert
        expect: () => [
          PokemonDetailState(
            status: .success,
            detail: detail(25, heightInMeters: 0.5),
          ),
        ],
      );

      blocTest<PokemonDetailCubit, PokemonDetailState>(
        'drops what an earlier load brings late',
        // Arrange
        setUp: () {
          when(() => repository.getDetail(id: 25))
              .thenAnswer((_) => pending.stream);
          answerDetail([const Left(NetworkFailure())], forceRefresh: true);
        },
        build: buildCubit,
        // Act
        act: (cubit) async {
          unawaited(cubit.load());
          await cubit.refresh();
          pending.add(Right(detail(25)));
          await Future<void>.delayed(Duration.zero);
        },
        // Assert
        expect: () => [
          const PokemonDetailState(status: .loading),
          const PokemonDetailState(status: .failure, failure: NetworkFailure()),
        ],
      );
    });

    test('stops emitting once closed', () async {
      // Arrange
      when(() => repository.getDetail(id: 25))
          .thenAnswer((_) => pending.stream);
      final cubit = buildCubit();
      unawaited(cubit.load());
      await cubit.close();

      // Act
      pending.add(Right(detail(25)));
      await Future<void>.delayed(Duration.zero);

      // Assert
      expect(cubit.state, const PokemonDetailState(status: .loading));
    });
  });
}
