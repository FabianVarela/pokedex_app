import 'package:drift/drift.dart';
import 'package:pokedex_storage/src/database/json_converter.dart';

/// The Pokémon of the list, by their position in it.
@DataClassName('ListEntryRow')
class ListEntries extends Table {
  IntColumn get position => integer()();
  IntColumn get pokemonId => integer()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text()();

  @override
  Set<Column<Object>> get primaryKey => {position};
}

/// The pages of the list that were saved, and when.
///
/// A page is only read back if it has a row here, so a page saved halfway is
/// never shown as complete.
@DataClassName('ListPageRow')
class ListPages extends Table {
  IntColumn get pageOffset => integer()();
  IntColumn get pageLimit => integer()();
  BoolColumn get hasMore => boolean()();
  DateTimeColumn get fetchedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {pageOffset, pageLimit};
}

/// The details that were opened.
@DataClassName('PokemonDetailRow')
class PokemonDetails extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text()();
  TextColumn get artworkUrl => text().nullable()();
  RealColumn get heightInMeters => real()();
  RealColumn get weightInKilograms => real()();
  IntColumn get baseExperience => integer().nullable()();
  TextColumn get types =>
      text().map(const JsonConverter<List<String>>(decodeStringList))();
  TextColumn get stats =>
      text().map(const JsonConverter<Map<String, int>>(decodeIntMap))();
  TextColumn get abilities =>
      text().map(const JsonConverter<Map<String, bool>>(decodeBoolMap))();
  DateTimeColumn get fetchedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// The favorites. They are user data, not cache: nothing expires or clears
/// them.
@DataClassName('FavoriteRow')
class Favorites extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
