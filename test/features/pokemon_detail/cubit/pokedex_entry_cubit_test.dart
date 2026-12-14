import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

import '../../../helpers/helpers.dart';

void main() {
  final spanish = entry();
  final english = entry(
    languageCode: 'en',
    genus: 'Mouse Pokémon',
    description: 'It keeps electricity in its cheeks.',
  );

  late MockPokedexEntryRepository repository;

  PokedexEntryCubit buildCubit() {
    return PokedexEntryCubit(repository: repository, id: 25);
  }

  void stubEntries(
    String languageCode,
    Stream<Either<Failure, PokedexEntry>> entries,
  ) {
    when(() => repository.getEntry(id: 25, languageCode: languageCode))
        .thenAnswer((_) => entries);
  }

  setUp(() {
    repository = MockPokedexEntryRepository();
  });

  group('PokedexEntryCubit', () {
    test('starts without an entry', () {
      // Act
      final state = buildCubit().state;

      // Assert
      expect(state, const PokedexEntryState());
    });

    group('load', () {
      blocTest<PokedexEntryCubit, PokedexEntryState>(
        'shows the stored entry and then the remote one',
        // Arrange
        setUp: () => stubEntries(
          'es',
          Stream.fromIterable([Right(entry(genus: null)), Right(spanish)]),
        ),
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(languageCode: 'es'),
        // Assert
        expect: () => [
          const PokedexEntryState(status: .loading, languageCode: 'es'),
          PokedexEntryState(
            status: .success,
            languageCode: 'es',
            entry: entry(genus: null),
          ),
          PokedexEntryState(
            status: .success,
            languageCode: 'es',
            entry: spanish,
          ),
        ],
      );

      blocTest<PokedexEntryCubit, PokedexEntryState>(
        'fails when nothing is stored and the API is out of reach',
        // Arrange
        setUp: () =>
            stubEntries('es', Stream.value(const Left(NetworkFailure()))),
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(languageCode: 'es'),
        // Assert
        expect: () => const [
          PokedexEntryState(status: .loading, languageCode: 'es'),
          PokedexEntryState(status: .failure, languageCode: 'es'),
        ],
      );

      blocTest<PokedexEntryCubit, PokedexEntryState>(
        'keeps the stored entry when the refresh fails',
        // Arrange
        setUp: () => stubEntries(
          'es',
          Stream.fromIterable([Right(spanish), const Left(NetworkFailure())]),
        ),
        build: buildCubit,
        // Act
        act: (cubit) => cubit.load(languageCode: 'es'),
        // Assert
        expect: () => [
          const PokedexEntryState(status: .loading, languageCode: 'es'),
          PokedexEntryState(
            status: .success,
            languageCode: 'es',
            entry: spanish,
          ),
        ],
      );

      blocTest<PokedexEntryCubit, PokedexEntryState>(
        'does nothing when the entry is already in the language',
        // Arrange
        build: buildCubit,
        seed: () => PokedexEntryState(
          status: .success,
          languageCode: 'es',
          entry: spanish,
        ),
        // Act
        act: (cubit) => cubit.load(languageCode: 'es'),
        // Assert
        expect: () => const <PokedexEntryState>[],
        verify: (_) => verifyNever(
          () => repository.getEntry(
            id: any(named: 'id'),
            languageCode: any(named: 'languageCode'),
          ),
        ),
      );

      blocTest<PokedexEntryCubit, PokedexEntryState>(
        'keeps the entry on screen while another language loads',
        // Arrange
        setUp: () => stubEntries('en', Stream.value(Right(english))),
        build: buildCubit,
        seed: () => PokedexEntryState(
          status: .success,
          languageCode: 'es',
          entry: spanish,
        ),
        // Act
        act: (cubit) => cubit.load(languageCode: 'en'),
        // Assert
        expect: () => [
          PokedexEntryState(
            status: .loading,
            languageCode: 'en',
            entry: spanish,
          ),
          PokedexEntryState(
            status: .success,
            languageCode: 'en',
            entry: english,
          ),
        ],
      );

      blocTest<PokedexEntryCubit, PokedexEntryState>(
        'drops what an earlier language brings late',
        // Arrange
        setUp: () {
          stubEntries('es', Stream.fromFuture(Future(() => Right(spanish))));
          stubEntries('en', Stream.value(Right(english)));
        },
        build: buildCubit,
        // Act
        act: (cubit) async {
          unawaited(cubit.load(languageCode: 'es'));
          await cubit.load(languageCode: 'en');
          await pumpEventQueue();
        },
        // Assert
        expect: () => [
          const PokedexEntryState(status: .loading, languageCode: 'es'),
          const PokedexEntryState(status: .loading, languageCode: 'en'),
          PokedexEntryState(
            status: .success,
            languageCode: 'en',
            entry: english,
          ),
        ],
      );
    });

    group('retry', () {
      blocTest<PokedexEntryCubit, PokedexEntryState>(
        'asks again in the same language after a failure',
        // Arrange
        setUp: () => stubEntries('es', Stream.value(Right(spanish))),
        build: buildCubit,
        seed: () =>
            const PokedexEntryState(status: .failure, languageCode: 'es'),
        // Act
        act: (cubit) => cubit.retry(),
        // Assert
        expect: () => [
          const PokedexEntryState(status: .loading, languageCode: 'es'),
          PokedexEntryState(
            status: .success,
            languageCode: 'es',
            entry: spanish,
          ),
        ],
      );

      blocTest<PokedexEntryCubit, PokedexEntryState>(
        'does nothing while the entry is shown',
        // Arrange
        build: buildCubit,
        seed: () => PokedexEntryState(
          status: .success,
          languageCode: 'es',
          entry: spanish,
        ),
        // Act
        act: (cubit) => cubit.retry(),
        // Assert
        expect: () => const <PokedexEntryState>[],
      );

      blocTest<PokedexEntryCubit, PokedexEntryState>(
        'does nothing before the first load',
        // Arrange
        build: buildCubit,
        // Act
        act: (cubit) => cubit.retry(),
        // Assert
        expect: () => const <PokedexEntryState>[],
      );
    });

    test('stops emitting once closed', () async {
      // Arrange
      final entries = StreamController<Either<Failure, PokedexEntry>>();
      addTearDown(entries.close);
      stubEntries('es', entries.stream);
      final cubit = buildCubit();
      final loading = cubit.load(languageCode: 'es');

      // Act
      await cubit.close();
      entries.add(Right(spanish));
      await entries.close();
      await loading;

      // Assert
      expect(
        cubit.state,
        const PokedexEntryState(status: .loading, languageCode: 'es'),
      );
    });
  });
}
