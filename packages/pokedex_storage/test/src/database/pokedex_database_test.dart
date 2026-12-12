import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_storage/pokedex_storage.dart';
import 'package:pokedex_storage/src/database/pokedex_database.dart';

import '../../helpers.dart';

/// The same database after a change to its schema.
class _NextVersionDatabase extends PokedexDatabase {
  new(super.e);

  @override
  int get schemaVersion => super.schemaVersion + 1;
}

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  group('PokedexDatabase migration', () {
    late File file;

    setUp(() async {
      final directory = await Directory.systemTemp.createTemp('pokedex_db');
      file = File('${directory.path}/pokedex.sqlite');
      addTearDown(() => directory.delete(recursive: true));
    });

    test('drops the cache and keeps the favorites on upgrade', () async {
      // Arrange
      final current = PokedexStorage(PokedexDatabase(NativeDatabase(file)));
      await current.writePage(
        offset: 0,
        limit: 1,
        page: StoredPage(items: [pokemon(1)], hasMore: true),
      );
      await current.writeDetail(detail());
      await current.addFavorite(pokemon(25));
      await current.close();

      // Act
      final upgraded = PokedexStorage(
        _NextVersionDatabase(NativeDatabase(file)),
      );
      addTearDown(upgraded.close);

      // Assert
      expect(await upgraded.readPage(offset: 0, limit: 1), isNull);
      expect(await upgraded.readDetail(25), isNull);
      expect(await upgraded.watchFavorites().first, [pokemon(25)]);
    });

    test('recreates the cache tables on upgrade', () async {
      // Arrange
      await PokedexStorage(PokedexDatabase(NativeDatabase(file))).close();
      final upgraded = PokedexStorage(
        _NextVersionDatabase(NativeDatabase(file)),
      );
      addTearDown(upgraded.close);

      // Act
      await upgraded.writeDetail(detail());

      // Assert
      expect(await upgraded.readDetail(25), isNotNull);
    });
  });
}
