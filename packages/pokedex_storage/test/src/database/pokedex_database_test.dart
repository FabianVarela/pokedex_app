import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_storage/pokedex_storage.dart';
import 'package:pokedex_storage/src/database/pokedex_database.dart';

import '../../generated_migrations/schema.dart';
import '../../helpers.dart';

void main() {
  late SchemaVerifier verifier;

  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    verifier = SchemaVerifier(GeneratedHelper());
  });

  group('PokedexDatabase migration', () {
    for (final from in GeneratedHelper.versions.where(
      (v) => v != GeneratedHelper.versions.last,
    )) {
      test('upgrades version $from to the current schema', () async {
        // Arrange
        final schema = await verifier.schemaAt(from);
        final database = PokedexDatabase(schema.newConnection());
        addTearDown(database.close);

        // Act & Assert
        await verifier.migrateAndValidate(database, database.schemaVersion);
      });
    }

    test('drops the cache and keeps the favorites from version 1', () async {
      // Arrange
      final schema = await verifier.schemaAt(1);
      const fetchedAt = '2026-12-13T10:00:00.000';
      schema.rawDatabase
        ..execute(
          'INSERT INTO list_pages (page_offset, page_limit, has_more, '
          'fetched_at) VALUES (0, 1, 1, ?)',
          [fetchedAt],
        )
        ..execute(
          'INSERT INTO pokemon_details (id, name, image_url, height_in_meters, '
          'weight_in_kilograms, types, stats, abilities, fetched_at) '
          "VALUES (25, 'pikachu', 'https://sprites/25.png', 0.4, 6, "
          """'["electric"]', '{"hp":35}', '{"static":false}', ?)""",
          [fetchedAt],
        )
        ..execute(
          'INSERT INTO favorites (id, name, image_url, added_at) '
          "VALUES (25, 'pokemon-25', 'https://sprites/25.png', ?)",
          [fetchedAt],
        );

      // Act
      final storage = PokedexStorage(PokedexDatabase(schema.newConnection()));
      addTearDown(storage.close);

      // Assert
      expect(await storage.readPage(offset: 0, limit: 1), isNull);
      expect(await storage.readDetail(25), isNull);
      expect(await storage.watchFavorites().first, [pokemon(25)]);
    });
  });
}
