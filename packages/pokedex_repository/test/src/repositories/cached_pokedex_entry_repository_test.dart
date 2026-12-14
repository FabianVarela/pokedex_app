import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/pokedex_repository.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

import '../../helpers/helpers.dart';

void main() {
  final now = DateTime(2026, 12, 13, 10);
  const abilityNames = ['static', 'lightning-rod'];

  late MockPokeApiClient client;
  late MockPokedexStorage storage;
  late CachedPokedexEntryRepository repository;

  void storeDetail(StoredPokemonDetail? detail) {
    when(() => storage.readDetail(25)).thenAnswer((_) async {
      return detail == null ? null : Cached(value: detail, fetchedAt: now);
    });
  }

  void storeEntry({required Duration age}) {
    storeDetail(storedDetail());
    when(() => storage.readSpecies(25)).thenAnswer((_) async {
      return Cached(value: storedSpecies(), fetchedAt: now.subtract(age));
    });
    for (final name in abilityNames) {
      when(() => storage.readAbility(name)).thenAnswer((_) async {
        return Cached(value: storedAbility(name), fetchedAt: now);
      });
    }
  }

  void answerRemoteEntry({int speciesId = 25}) {
    when(() => client.getPokemonSpecies(speciesId))
        .thenAnswer((_) async => speciesResponse(id: speciesId));
    for (final name in abilityNames) {
      when(() => client.getAbility(name))
          .thenAnswer((_) async => abilityResponse(name));
    }
  }

  Future<List<Either<Failure, PokedexEntry>>> getEntry({
    bool forceRefresh = false,
  }) {
    return repository
        .getEntry(id: 25, languageCode: 'es', forceRefresh: forceRefresh)
        .toList();
  }

  setUpAll(registerStorageFallbacks);

  setUp(() {
    client = MockPokeApiClient();
    storage = MockPokedexStorage();
    repository = CachedPokedexEntryRepository(
      client: client,
      storage: storage,
      clock: () => now,
    );
    storeDetail(null);
    when(() => storage.readSpecies(any())).thenAnswer((_) async => null);
    when(() => storage.readAbility(any())).thenAnswer((_) async => null);
    when(() => storage.writeSpecies(any())).thenAnswer((_) async {});
    when(() => storage.writeAbility(any())).thenAnswer((_) async {});
  });

  group('getEntry', () {
    test('emits only the stored entry while it is fresh', () async {
      // Arrange
      storeEntry(age: const Duration(days: 1));

      // Act
      final events = await getEntry();

      // Assert
      expect(events, [const Right<Failure, PokedexEntry>(spanishEntry)]);
      verifyZeroInteractions(client);
    });

    test('emits the stored entry, then the remote one, when expired', () async {
      // Arrange
      storeEntry(age: const Duration(days: 31));
      answerRemoteEntry();

      // Act
      final events = await getEntry();

      // Assert
      expect(events, [
        const Right<Failure, PokedexEntry>(spanishEntry),
        const Right<Failure, PokedexEntry>(spanishEntry),
      ]);
    });

    test('refreshes a fresh entry when forced', () async {
      // Arrange
      storeEntry(age: Duration.zero);
      answerRemoteEntry();

      // Act
      final events = await getEntry(forceRefresh: true);

      // Assert
      expect(events, hasLength(2));
      verify(() => client.getPokemonSpecies(25)).called(1);
    });

    test('fetches and stores the species and abilities of the stored '
        'detail', () async {
      // Arrange
      storeDetail(storedDetail());
      answerRemoteEntry();

      // Act
      final events = await getEntry();

      // Assert
      expect(events, [const Right<Failure, PokedexEntry>(spanishEntry)]);
      verify(() => storage.writeSpecies(storedSpecies())).called(1);
      for (final name in abilityNames) {
        verify(() => storage.writeAbility(storedAbility(name))).called(1);
      }
      verifyNever(() => client.getPokemonDetail(any()));
    });

    test('fetches an ability that is not stored with the rest', () async {
      // Arrange
      storeEntry(age: Duration.zero);
      when(() => storage.readAbility('lightning-rod'))
          .thenAnswer((_) async => null);
      answerRemoteEntry();

      // Act
      final events = await getEntry();

      // Assert
      expect(events, [const Right<Failure, PokedexEntry>(spanishEntry)]);
    });

    test('asks the API for the detail when none is stored', () async {
      // Arrange
      when(() => client.getPokemonDetail(25))
          .thenAnswer((_) async => detailResponse());
      answerRemoteEntry();

      // Act
      final events = await getEntry();

      // Assert
      expect(events, [const Right<Failure, PokedexEntry>(spanishEntry)]);
    });

    test('asks the API for the species of a form', () async {
      // Arrange
      storeDetail(storedDetail(speciesId: null));
      when(() => client.getPokemonDetail(25))
          .thenAnswer((_) async => detailResponse(speciesId: 386));
      answerRemoteEntry(speciesId: 386);

      // Act
      await getEntry();

      // Assert
      verify(() => client.getPokemonSpecies(386)).called(1);
    });

    test('uses the id as the species when the API sends none', () async {
      // Arrange
      when(() => client.getPokemonDetail(25))
          .thenAnswer((_) async => detailResponse(speciesId: null));
      answerRemoteEntry();

      // Act
      await getEntry();

      // Assert
      verify(() => client.getPokemonSpecies(25)).called(1);
    });

    test('emits a failure when nothing is stored and offline', () async {
      // Arrange
      when(() => client.getPokemonDetail(25))
          .thenThrow(const PokeApiNetworkException());

      // Act
      final events = await getEntry();

      // Assert
      expect(events, [const Left<Failure, PokedexEntry>(NetworkFailure())]);
    });

    test('keeps the stored entry and adds the failure when an ability '
        'cannot be fetched', () async {
      // Arrange
      storeEntry(age: const Duration(days: 31));
      answerRemoteEntry();
      when(() => client.getAbility('lightning-rod'))
          .thenThrow(const PokeApiNotFoundException());

      // Act
      final events = await getEntry();

      // Assert
      expect(events, [
        const Right<Failure, PokedexEntry>(spanishEntry),
        const Left<Failure, PokedexEntry>(NotFoundFailure()),
      ]);
      verifyNever(() => storage.writeSpecies(any()));
    });

    test('emits the remote entry when the storage fails', () async {
      // Arrange
      when(() => storage.readDetail(25)).thenThrow(Exception('locked'));
      when(() => storage.writeSpecies(any())).thenThrow(Exception('full'));
      when(() => client.getPokemonDetail(25))
          .thenAnswer((_) async => detailResponse());
      answerRemoteEntry();

      // Act
      final events = await getEntry();

      // Assert
      expect(events, [const Right<Failure, PokedexEntry>(spanishEntry)]);
    });
  });
}
