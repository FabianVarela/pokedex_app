import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/src/mappers/failure_mapper.dart';
import 'package:pokedex_repository/src/mappers/local_mapper.dart';
import 'package:pokedex_repository/src/mappers/remote_mapper.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

/// A [PokemonRepository] that shows what is stored first and refreshes it
/// from the PokéAPI when it is missing or older than its time to live.
///
/// The remote data always wins: it replaces what is stored. The local
/// storage is a best effort; if it fails, the data comes from the API alone.
class CachedPokemonRepository implements PokemonRepository {
  new({
    required this._client,
    required this._storage,
    this.pageTtl = const Duration(days: 1),
    this.detailTtl = const Duration(days: 7),
    this.storageTimeout = const Duration(seconds: 3),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final PokeApiClient _client;
  final PokedexStorage _storage;
  final DateTime Function() _clock;

  /// How long a stored page is shown without asking the API again.
  final Duration pageTtl;

  /// How long a stored detail is shown without asking the API again. Details
  /// barely change, so it is longer than [pageTtl].
  final Duration detailTtl;

  /// How long a read or a write of the storage may take before it is given
  /// up and the data comes from the API alone. A database that never opens,
  /// as on a web server missing the SQLite files, must not freeze the app.
  final Duration storageTimeout;

  @override
  Stream<Either<Failure, PokemonPage>> getPage({
    required int offset,
    required int limit,
    bool forceRefresh = false,
  }) async* {
    final cached = await _readSafely(
      () => _storage.readPage(offset: offset, limit: limit),
    );

    if (cached != null) {
      yield Right(cached.value.toDomain());
      if (!forceRefresh && _isFresh(cached, pageTtl)) return;
    }

    try {
      final response = await _client.getPokemonList(
        offset: offset,
        limit: limit,
      );
      final page = response.toDomain();

      await _writeSafely(
        () => _storage.writePage(
          offset: offset,
          limit: limit,
          page: page.toStored(),
        ),
      );
      yield Right(page);
    } on PokeApiException catch (error) {
      yield Left(error.toFailure());
    }
  }

  @override
  Stream<Either<Failure, PokemonDetail>> getDetail({
    required int id,
    bool forceRefresh = false,
  }) async* {
    final cached = await _readSafely(() => _storage.readDetail(id));
    if (cached != null) {
      yield Right(cached.value.toDomain());
      if (!forceRefresh && _isFresh(cached, detailTtl)) return;
    }

    try {
      final response = await _client.getPokemonDetail(id);
      final detail = response.toDomain();

      await _writeSafely(() => _storage.writeDetail(detail.toStored()));
      yield Right(detail);
    } on PokeApiException catch (error) {
      yield Left(error.toFailure());
    }
  }

  @override
  Future<Either<Failure, List<PokemonSummary>>> searchStored(
    String query,
  ) async {
    try {
      final results = await _storage.search(query);
      return Right([for (final result in results) result.toDomain()]);
    } on Exception {
      return const Left(CacheFailure());
    }
  }

  bool _isFresh(Cached<Object?> cached, Duration ttl) {
    return _clock().difference(cached.fetchedAt) < ttl;
  }

  Future<T?> _readSafely<T>(Future<T?> Function() read) async {
    try {
      return await read().timeout(storageTimeout);
    } on Exception {
      return null;
    }
  }

  Future<void> _writeSafely(Future<void> Function() write) async {
    try {
      await write().timeout(storageTimeout);
    } on Exception {
      return;
    }
  }
}
