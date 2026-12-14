import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/src/mappers/entry_mapper.dart';
import 'package:pokedex_repository/src/mappers/failure_mapper.dart';
import 'package:pokedex_repository/src/mappers/local_mapper.dart';
import 'package:pokedex_repository/src/mappers/remote_mapper.dart';
import 'package:pokedex_repository/src/repositories/guarded_storage.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

/// A [PokedexEntryRepository] that builds each entry from the species and
/// the abilities of a Pokémon, stored first and refreshed from the PokéAPI
/// when they are missing or older than [entryTtl].
///
/// It reads the species and the abilities from the stored detail, which the
/// detail screen saves before it asks for the entry, and from the API when
/// there is none. Every language is stored, so changing it works offline.
class CachedPokedexEntryRepository
    with GuardedStorage
    implements PokedexEntryRepository {
  new({
    required this._client,
    required this._storage,
    this.entryTtl = const Duration(days: 30),
    this.storageTimeout = const Duration(seconds: 3),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final PokeApiClient _client;
  final PokedexStorage _storage;
  final DateTime Function() _clock;

  /// How long a stored entry is shown without asking the API again. The
  /// texts only change with a new game.
  final Duration entryTtl;

  @override
  final Duration storageTimeout;

  @override
  Stream<Either<Failure, PokedexEntry>> getEntry({
    required int id,
    required String languageCode,
    bool forceRefresh = false,
  }) async* {
    final detail = (await readSafely(() => _storage.readDetail(id)))?.value;
    final stored = detail == null ? null : await _readStored(detail);

    if (stored != null) {
      yield Right(stored.toEntry(languageCode));
      final age = _clock().difference(stored.fetchedAt);
      if (!forceRefresh && age < entryTtl) return;
    }

    try {
      final remote = await _fetch(await _detailWithSpecies(id, detail));
      yield Right(remote.toEntry(languageCode));
    } on PokeApiException catch (error) {
      yield Left(error.toFailure());
    }
  }

  /// The stored parts of the entry of [detail], or null when any of them is
  /// missing.
  Future<_EntryParts?> _readStored(StoredPokemonDetail detail) async {
    final speciesId = detail.speciesId;
    if (speciesId == null) return null;

    final species = await readSafely(() => _storage.readSpecies(speciesId));
    if (species == null) return null;

    final abilities = <StoredAbility>[];
    for (final name in detail.abilities.keys) {
      final ability = await readSafely(() => _storage.readAbility(name));
      if (ability == null) return null;
      abilities.add(ability.value);
    }

    return _EntryParts(
      pokemonName: detail.name,
      species: species.value,
      abilities: abilities,
      fetchedAt: species.fetchedAt,
    );
  }

  /// The [stored] detail when it knows its species, or the one of the API.
  Future<StoredPokemonDetail> _detailWithSpecies(
    int id,
    StoredPokemonDetail? stored,
  ) async {
    if (stored case StoredPokemonDetail(speciesId: _?)) return stored;

    final response = await _client.getPokemonDetail(id);
    return response.toDomain().toStored(speciesId: response.speciesId);
  }

  /// Gets the species and the abilities of [detail] from the API, and
  /// stores them.
  Future<_EntryParts> _fetch(StoredPokemonDetail detail) async {
    final speciesResponse = await _client.getPokemonSpecies(
      detail.speciesId ?? detail.id,
    );

    final abilityResponses = await Future.wait(
      detail.abilities.keys.map(_client.getAbility),
    );

    final species = speciesResponse.toStored();
    final abilities = [for (final r in abilityResponses) r.toStored()];

    await writeSafely(() => _storage.writeSpecies(species));
    for (final ability in abilities) {
      await writeSafely(() => _storage.writeAbility(ability));
    }

    return _EntryParts(
      pokemonName: detail.name,
      species: species,
      abilities: abilities,
      fetchedAt: _clock(),
    );
  }
}

/// What an entry is built from.
final class const _EntryParts({
  required final String pokemonName,
  required final StoredSpecies species,
  required final List<StoredAbility> abilities,
  required final DateTime fetchedAt,
}) {
  PokedexEntry toEntry(String languageCode) {
    return species.toEntry(
      languageCode: languageCode,
      pokemonName: pokemonName,
      abilities: abilities,
    );
  }
}
