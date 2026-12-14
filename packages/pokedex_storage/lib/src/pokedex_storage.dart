import 'package:drift/drift.dart';
import 'package:pokedex_storage/src/database/pokedex_database.dart';
import 'package:pokedex_storage/src/models/cached.dart';
import 'package:pokedex_storage/src/models/stored_ability.dart';
import 'package:pokedex_storage/src/models/stored_page.dart';
import 'package:pokedex_storage/src/models/stored_pokemon.dart';
import 'package:pokedex_storage/src/models/stored_pokemon_detail.dart';
import 'package:pokedex_storage/src/models/stored_species.dart';

/// The local storage of the Pokédex.
///
/// It keeps Drift to itself: callers only see the models of this package.
/// It stores and reads; deciding when data is too old is up to the caller,
/// with the `fetchedAt` of each [Cached] value.
class PokedexStorage {
  /// Uses [_database] and stamps what it saves with [clock].
  new(this._database, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final PokedexDatabase _database;
  final DateTime Function() _clock;

  /// The page saved for [offset] and [limit], or null if there is none.
  Future<Cached<StoredPage>?> readPage({
    required int offset,
    required int limit,
  }) async {
    final page = await _database.managers.listPages
        .filter((p) => p.pageOffset(offset) & p.pageLimit(limit))
        .getSingleOrNull();
    if (page == null) return null;

    final entries =
        await (_database.select(_database.listEntries)
              ..where((e) {
                return e.position.isBetweenValues(offset, offset + limit - 1);
              })
              ..orderBy([(e) => OrderingTerm.asc(e.position)]))
            .get();

    return Cached(
      value: StoredPage(
        items: [for (final entry in entries) entry.toStoredPokemon()],
        hasMore: page.hasMore,
      ),
      fetchedAt: page.fetchedAt,
    );
  }

  /// Saves [page] for [offset] and [limit], replacing what was there.
  Future<void> writePage({
    required int offset,
    required int limit,
    required StoredPage page,
  }) {
    final db = _database;
    return db.transaction(() async {
      await (db.delete(db.listEntries)..where(
            (e) => e.position.isBetweenValues(offset, offset + limit - 1),
          ))
          .go();

      await db.batch((batch) {
        batch
          ..insertAll(db.listEntries, [
            for (final (index, pokemon) in page.items.indexed)
              ListEntriesCompanion.insert(
                position: Value(offset + index),
                pokemonId: pokemon.id,
                name: pokemon.name,
                imageUrl: pokemon.imageUrl,
              ),
          ])
          ..insert(
            db.listPages,
            ListPagesCompanion.insert(
              pageOffset: offset,
              pageLimit: limit,
              hasMore: page.hasMore,
              fetchedAt: _clock(),
            ),
            mode: InsertMode.insertOrReplace,
          );
      });
    });
  }

  /// The detail saved for [id], or null if there is none.
  Future<Cached<StoredPokemonDetail>?> readDetail(int id) async {
    final row = await _database.managers.pokemonDetails
        .filter((d) => d.id(id))
        .getSingleOrNull();

    if (row == null) return null;
    return Cached(value: row.toStoredDetail(), fetchedAt: row.fetchedAt);
  }

  /// Saves [detail], replacing what was there.
  Future<void> writeDetail(StoredPokemonDetail detail) {
    return _database
        .into(_database.pokemonDetails)
        .insertOnConflictUpdate(
          PokemonDetailsCompanion.insert(
            id: Value(detail.id),
            name: detail.name,
            imageUrl: detail.imageUrl,
            artworkUrl: Value(detail.artworkUrl),
            heightInMeters: detail.heightInMeters,
            weightInKilograms: detail.weightInKilograms,
            baseExperience: Value(detail.baseExperience),
            types: detail.types,
            stats: detail.stats,
            abilities: detail.abilities,
            speciesId: Value(detail.speciesId),
            cryUrl: Value(detail.cryUrl),
            fetchedAt: _clock(),
          ),
        );
  }

  /// The species saved for [id], or null if there is none.
  Future<Cached<StoredSpecies>?> readSpecies(int id) async {
    final row = await _database.managers.pokemonSpecies
        .filter((s) => s.id(id))
        .getSingleOrNull();

    if (row == null) return null;
    return Cached(value: row.toStoredSpecies(), fetchedAt: row.fetchedAt);
  }

  /// Saves [species], replacing what was there.
  Future<void> writeSpecies(StoredSpecies species) {
    return _database
        .into(_database.pokemonSpecies)
        .insertOnConflictUpdate(
          PokemonSpeciesCompanion.insert(
            id: Value(species.id),
            names: species.names,
            genera: species.genera,
            flavorTexts: species.flavorTexts,
            fetchedAt: _clock(),
          ),
        );
  }

  /// The ability saved as [name], or null if there is none.
  Future<Cached<StoredAbility>?> readAbility(String name) async {
    final row = await _database.managers.abilities
        .filter((a) => a.name(name))
        .getSingleOrNull();

    if (row == null) return null;
    return Cached(
      value: StoredAbility(name: row.name, names: row.names),
      fetchedAt: row.fetchedAt,
    );
  }

  /// Saves [ability], replacing what was there.
  Future<void> writeAbility(StoredAbility ability) {
    return _database
        .into(_database.abilities)
        .insertOnConflictUpdate(
          AbilitiesCompanion.insert(
            name: ability.name,
            names: ability.names,
            fetchedAt: _clock(),
          ),
        );
  }

  /// Finds up to [limit] stored Pokémon whose name contains [query], or whose
  /// id is [query], sorted by id.
  ///
  /// It looks in the list, the details and the favorites. Spaces in [query]
  /// match the dashes of names such as `mr-mime`.
  Future<List<StoredPokemon>> search(String query, {int limit = 50}) async {
    final term = query.trim().toLowerCase().replaceAll(RegExp(r'\s+'), '-');
    if (term.isEmpty) return const [];

    final search = _SearchTerm(term);
    final db = _database;
    final results = await Future.wait([
      (db.select(db.listEntries)
            ..where((e) => search.matches(e.name, e.pokemonId)))
          .map((e) => e.toStoredPokemon())
          .get(),
      (db.select(
        db.pokemonDetails,
      )..where((d) => search.matches(d.name, d.id))).map((d) {
        return StoredPokemon(id: d.id, name: d.name, imageUrl: d.imageUrl);
      }).get(),
      (db.select(db.favorites)..where((f) => search.matches(f.name, f.id)))
          .map((f) => f.toStoredPokemon())
          .get(),
    ]);

    final byId = <int, StoredPokemon>{
      for (final pokemon in results.expand((list) => list)) pokemon.id: pokemon,
    };

    return (byId.values.toList()..sort((a, b) => a.id.compareTo(b.id)))
        .take(limit)
        .toList();
  }

  /// Emits the favorites sorted by id, and again each time they change.
  Stream<List<StoredPokemon>> watchFavorites() {
    return (_database.select(_database.favorites)
          ..orderBy([(f) => OrderingTerm.asc(f.id)]))
        .map((f) => f.toStoredPokemon())
        .watch();
  }

  /// Adds [pokemon] to the favorites. Adding it twice keeps one.
  Future<void> addFavorite(StoredPokemon pokemon) {
    return _database
        .into(_database.favorites)
        .insertOnConflictUpdate(
          FavoritesCompanion.insert(
            id: Value(pokemon.id),
            name: pokemon.name,
            imageUrl: pokemon.imageUrl,
            addedAt: _clock(),
          ),
        );
  }

  /// Removes the Pokémon with the given [id] from the favorites.
  Future<void> removeFavorite(int id) {
    return _database.managers.favorites.filter((f) => f.id(id)).delete();
  }

  /// Deletes everything but the favorites.
  Future<void> clearCache() {
    return _database.transaction(() async {
      for (final table in _database.cacheTables) {
        await _database.delete(table).go();
      }
    });
  }

  /// Closes the database.
  Future<void> close() => _database.close();
}

/// A search term, as the conditions of a query.
final class _SearchTerm {
  /// [term] is matched as typed: `%` and `_` are not wildcards.
  new(String term)
    : _pattern = '%${term.replaceAllMapped(_wildcards, _escape)}%',
      _id = int.tryParse(term);

  static final _wildcards = RegExp(r'[\\%_]');

  final String _pattern;
  final int? _id;

  static String _escape(Match match) => '\\${match[0]}';

  /// Whether the [name] column contains the term, or the [id] column equals
  /// it when the term is a number.
  Expression<bool> matches(
    GeneratedColumn<String> name,
    GeneratedColumn<int> id,
  ) {
    final byName = name.like(_pattern, escapeChar: r'\');
    final number = _id;
    return number == null ? byName : byName | id.equals(number);
  }
}

extension on ListEntryRow {
  StoredPokemon toStoredPokemon() =>
      StoredPokemon(id: pokemonId, name: name, imageUrl: imageUrl);
}

extension on FavoriteRow {
  StoredPokemon toStoredPokemon() =>
      StoredPokemon(id: id, name: name, imageUrl: imageUrl);
}

extension on PokemonDetailRow {
  StoredPokemonDetail toStoredDetail() => StoredPokemonDetail(
    id: id,
    name: name,
    imageUrl: imageUrl,
    artworkUrl: artworkUrl,
    heightInMeters: heightInMeters,
    weightInKilograms: weightInKilograms,
    baseExperience: baseExperience,
    types: types,
    stats: stats,
    abilities: abilities,
    speciesId: speciesId,
    cryUrl: cryUrl,
  );
}

extension on PokemonSpeciesRow {
  StoredSpecies toStoredSpecies() => StoredSpecies(
    id: id,
    names: names,
    genera: genera,
    flavorTexts: flavorTexts,
  );
}
