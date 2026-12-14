import 'package:drift/drift.dart';
import 'package:pokedex_storage/src/database/json_converter.dart';
import 'package:pokedex_storage/src/database/tables.dart';

part 'pokedex_database.g.dart';

@DriftDatabase(
  tables: [
    ListEntries,
    ListPages,
    PokemonDetails,
    PokemonSpecies,
    Abilities,
    Favorites,
  ],
)
class PokedexDatabase extends _$PokedexDatabase {
  new(super.e);

  /// Raise it with every change to the tables, and save the new schema with
  /// `dart run drift_dev schema dump`, so the migration is tested from every
  /// earlier version.
  @override
  int get schemaVersion => 2;

  /// The tables that only hold data the API can send again.
  List<TableInfo<Table, Object?>> get cacheTables => [
    listEntries,
    listPages,
    pokemonDetails,
    pokemonSpecies,
    abilities,
  ];

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      for (final table in cacheTables) {
        await migrator.deleteTable(table.actualTableName);
        await migrator.createTable(table);
      }
    },
  );
}
