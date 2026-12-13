import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/pokedex_repository.dart';
import 'package:pokedex_repository/src/mappers/local_mapper.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

import '../../helpers/helpers.dart';

void main() {
  final now = DateTime(2026, 12, 12, 10);
  final staleStoredPage = StoredPage(
    items: [storedPokemon(1, 'stale')],
    hasMore: true,
  );

  late MockPokeApiClient client;
  late MockPokedexStorage storage;
  late CachedPokemonRepository repository;

  void storePage(StoredPage page, {required Duration age}) {
    when(() => storage.readPage(offset: 0, limit: 2)).thenAnswer(
      (_) async => Cached(value: page, fetchedAt: now.subtract(age)),
    );
  }

  void answerRemotePage() {
    when(() => client.getPokemonList(offset: 0, limit: 2))
        .thenAnswer((_) async => listResponse());
  }

  setUpAll(registerStorageFallbacks);

  setUp(() {
    client = MockPokeApiClient();
    storage = MockPokedexStorage();
    repository = CachedPokemonRepository(
      client: client,
      storage: storage,
      clock: () => now,
    );
    when(
      () => storage.writePage(
        offset: any(named: 'offset'),
        limit: any(named: 'limit'),
        page: any(named: 'page'),
      ),
    ).thenAnswer((_) async {});
    when(() => storage.writeDetail(any())).thenAnswer((_) async {});
  });

  group('getPage', () {
    setUp(() {
      when(() => storage.readPage(offset: 0, limit: 2))
          .thenAnswer((_) async => null);
    });

    test('fetches and stores the page when nothing is stored', () async {
      // Arrange
      answerRemotePage();

      // Act
      final events = await repository.getPage(offset: 0, limit: 2).toList();

      // Assert
      expect(events, [Right<Failure, PokemonPage>(domainPage())]);
      verify(
        () => storage.writePage(
          offset: 0,
          limit: 2,
          page: domainPage().toStored(),
        ),
      ).called(1);
    });

    test('emits only the stored page while it is fresh', () async {
      // Arrange
      storePage(staleStoredPage, age: const Duration(hours: 23));

      // Act
      final events = await repository.getPage(offset: 0, limit: 2).toList();

      // Assert
      expect(events, [Right<Failure, PokemonPage>(staleStoredPage.toDomain())]);
      verifyNever(
        () => client.getPokemonList(
          offset: any(named: 'offset'),
          limit: any(named: 'limit'),
        ),
      );
    });

    test('emits the stored page, then the remote one, when expired', () async {
      // Arrange
      storePage(staleStoredPage, age: const Duration(days: 1));
      answerRemotePage();

      // Act
      final events = await repository.getPage(offset: 0, limit: 2).toList();

      // Assert
      expect(events, [
        Right<Failure, PokemonPage>(staleStoredPage.toDomain()),
        Right<Failure, PokemonPage>(domainPage()),
      ]);
    });

    test('refreshes a fresh page when forced', () async {
      // Arrange
      storePage(staleStoredPage, age: Duration.zero);
      answerRemotePage();

      // Act
      final events = await repository
          .getPage(offset: 0, limit: 2, forceRefresh: true)
          .toList();

      // Assert
      expect(events, hasLength(2));
      expect(events.last, Right<Failure, PokemonPage>(domainPage()));
    });

    test('emits a failure when nothing is stored and offline', () async {
      // Arrange
      when(() => client.getPokemonList(offset: 0, limit: 2))
          .thenThrow(const PokeApiNetworkException());

      // Act
      final events = await repository.getPage(offset: 0, limit: 2).toList();

      // Assert
      expect(events, [const Left<Failure, PokemonPage>(NetworkFailure())]);
    });

    test('keeps the stored page and adds the failure when offline', () async {
      // Arrange
      storePage(staleStoredPage, age: const Duration(days: 2));
      when(() => client.getPokemonList(offset: 0, limit: 2))
          .thenThrow(const PokeApiServerException(503));

      // Act
      final events = await repository.getPage(offset: 0, limit: 2).toList();

      // Assert
      expect(events, [
        Right<Failure, PokemonPage>(staleStoredPage.toDomain()),
        const Left<Failure, PokemonPage>(ServerFailure(statusCode: 503)),
      ]);
    });

    test('fetches from the API when the storage cannot be read', () async {
      // Arrange
      when(() => storage.readPage(offset: 0, limit: 2))
          .thenThrow(Exception('disk error'));
      answerRemotePage();

      // Act
      final events = await repository.getPage(offset: 0, limit: 2).toList();

      // Assert
      expect(events, [Right<Failure, PokemonPage>(domainPage())]);
    });

    test('fetches from the API when the storage does not answer', () async {
      // Arrange
      repository = CachedPokemonRepository(
        client: client,
        storage: storage,
        storageTimeout: const Duration(milliseconds: 10),
        clock: () => now,
      );
      when(() => storage.readPage(offset: 0, limit: 2))
          .thenAnswer((_) => Completer<Cached<StoredPage>?>().future);
      when(
        () => storage.writePage(
          offset: any(named: 'offset'),
          limit: any(named: 'limit'),
          page: any(named: 'page'),
        ),
      ).thenAnswer((_) => Completer<void>().future);
      answerRemotePage();

      // Act
      final events = await repository.getPage(offset: 0, limit: 2).toList();

      // Assert
      expect(events, [Right<Failure, PokemonPage>(domainPage())]);
    });

    test('emits the remote page when it cannot be stored', () async {
      // Arrange
      answerRemotePage();
      when(
        () => storage.writePage(
          offset: any(named: 'offset'),
          limit: any(named: 'limit'),
          page: any(named: 'page'),
        ),
      ).thenThrow(Exception('disk full'));

      // Act
      final events = await repository.getPage(offset: 0, limit: 2).toList();

      // Assert
      expect(events, [Right<Failure, PokemonPage>(domainPage())]);
    });
  });

  group('getDetail', () {
    setUp(() {
      when(() => storage.readDetail(25)).thenAnswer((_) async => null);
    });

    test('fetches and stores the detail when nothing is stored', () async {
      // Arrange
      when(() => client.getPokemonDetail(25))
          .thenAnswer((_) async => detailResponse());

      // Act
      final events = await repository.getDetail(id: 25).toList();

      // Assert
      expect(events, [Right<Failure, PokemonDetail>(domainDetail())]);
      verify(() => storage.writeDetail(storedDetail())).called(1);
    });

    test('emits only the stored detail while it is fresh', () async {
      // Arrange
      when(() => storage.readDetail(25)).thenAnswer(
        (_) async => Cached(
          value: storedDetail(),
          fetchedAt: now.subtract(const Duration(days: 6)),
        ),
      );

      // Act
      final events = await repository.getDetail(id: 25).toList();

      // Assert
      expect(events, [Right<Failure, PokemonDetail>(domainDetail())]);
      verifyNever(() => client.getPokemonDetail(any()));
    });

    test(
      'emits the stored detail, then the remote one, when expired',
      () async {
        // Arrange
        when(() => storage.readDetail(25)).thenAnswer(
          (_) async => Cached(
            value: storedDetail(name: 'old-name'),
            fetchedAt: now.subtract(const Duration(days: 7)),
          ),
        );
        when(() => client.getPokemonDetail(25))
            .thenAnswer((_) async => detailResponse());

        // Act
        final events = await repository.getDetail(id: 25).toList();

        // Assert
        expect(events, [
          Right<Failure, PokemonDetail>(domainDetail(name: 'old-name')),
          Right<Failure, PokemonDetail>(domainDetail()),
        ]);
      },
    );

    test('refreshes a fresh detail when forced', () async {
      // Arrange
      when(
        () => storage.readDetail(25),
      ).thenAnswer((_) async => Cached(value: storedDetail(), fetchedAt: now));
      when(() => client.getPokemonDetail(25))
          .thenAnswer((_) async => detailResponse());

      // Act
      final events = await repository
          .getDetail(id: 25, forceRefresh: true)
          .toList();

      // Assert
      expect(events, hasLength(2));
    });

    test('emits a not found failure for an id the API does not have', () async {
      // Arrange
      when(() => client.getPokemonDetail(25))
          .thenThrow(const PokeApiNotFoundException());

      // Act
      final events = await repository.getDetail(id: 25).toList();

      // Assert
      expect(events, [const Left<Failure, PokemonDetail>(NotFoundFailure())]);
    });
  });

  group('searchStored', () {
    test('maps the stored results to the domain', () async {
      // Arrange
      when(() => storage.search('chu'))
          .thenAnswer((_) async => [storedPokemon(25, 'pikachu')]);

      // Act
      final result = await repository.searchStored('chu');

      // Assert
      expect(
        result,
        Right<Failure, List<PokemonSummary>>([summary(25, 'pikachu')]),
      );
    });

    test('returns a cache failure when the storage fails', () async {
      // Arrange
      when(() => storage.search(any())).thenThrow(Exception('disk error'));

      // Act
      final result = await repository.searchStored('chu');

      // Assert
      expect(result, const Left<Failure, List<PokemonSummary>>(CacheFailure()));
    });
  });
}
