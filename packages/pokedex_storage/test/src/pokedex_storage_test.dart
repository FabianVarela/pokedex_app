import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_storage/pokedex_storage.dart';
import 'package:pokedex_storage/src/database/pokedex_database.dart';

import '../helpers.dart';

void main() {
  late PokedexStorage storage;
  late DateTime now;

  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  setUp(() {
    now = DateTime(2026, 12, 12, 10);
    storage = PokedexStorage(
      PokedexDatabase(NativeDatabase.memory()),
      clock: () => now,
    );
  });

  tearDown(() => storage.close());

  group('pages', () {
    const page = StoredPage(items: [], hasMore: true);
    final firstPage = StoredPage(
      items: [pokemon(1), pokemon(2)],
      hasMore: true,
    );

    test('reads null for a page that was never saved', () async {
      // Act & Assert
      expect(await storage.readPage(offset: 0, limit: 2), isNull);
    });

    test('reads back a saved page in order, with when it was saved', () async {
      // Arrange
      await storage.writePage(offset: 0, limit: 2, page: firstPage);

      // Act & Assert
      expect(
        await storage.readPage(offset: 0, limit: 2),
        Cached(value: firstPage, fetchedAt: now),
      );
    });

    test('keeps each page apart', () async {
      // Arrange
      final secondPage = StoredPage(items: [pokemon(3)], hasMore: false);

      // Act
      await storage.writePage(offset: 0, limit: 2, page: firstPage);
      await storage.writePage(offset: 2, limit: 2, page: secondPage);

      // Assert
      expect((await storage.readPage(offset: 0, limit: 2))?.value, firstPage);
      expect((await storage.readPage(offset: 2, limit: 2))?.value, secondPage);
    });

    test('reads null for a page whose items were saved by another', () async {
      // Arrange
      await storage.writePage(offset: 0, limit: 4, page: firstPage);

      // Act & Assert
      expect(await storage.readPage(offset: 0, limit: 2), isNull);
    });

    test('replaces a page, dropping items it no longer has', () async {
      // Arrange
      await storage.writePage(offset: 0, limit: 2, page: firstPage);
      now = now.add(const Duration(hours: 1));
      final newPage = StoredPage(
        items: [pokemon(1, 'renamed')],
        hasMore: false,
      );

      // Act
      await storage.writePage(offset: 0, limit: 2, page: newPage);

      // Assert
      expect(
        await storage.readPage(offset: 0, limit: 2),
        Cached(value: newPage, fetchedAt: now),
      );
    });

    test('saves an empty page', () async {
      // Arrange
      await storage.writePage(offset: 0, limit: 2, page: page);

      // Act & Assert
      expect((await storage.readPage(offset: 0, limit: 2))?.value, page);
    });
  });

  group('details', () {
    test('reads null for a detail that was never saved', () async {
      // Act & Assert
      expect(await storage.readDetail(25), isNull);
    });

    test('reads back a saved detail, with when it was saved', () async {
      // Arrange
      await storage.writeDetail(detail());

      // Act & Assert
      expect(
        await storage.readDetail(25),
        Cached(value: detail(), fetchedAt: now),
      );
    });

    test('keeps the order of the stats and abilities', () async {
      // Arrange
      await storage.writeDetail(detail());

      // Act
      final stored = (await storage.readDetail(25))!.value;

      // Assert
      expect(stored.stats.keys, ['hp', 'speed']);
      expect(stored.abilities.keys, ['static', 'lightning-rod']);
    });

    test('replaces a saved detail, optional fields included', () async {
      // Arrange
      await storage.writeDetail(detail());
      now = now.add(const Duration(days: 1));
      final updated = detail(
        artworkUrl: null,
        baseExperience: null,
        speciesId: null,
        cryUrl: null,
      );

      // Act
      await storage.writeDetail(updated);

      // Assert
      expect(
        await storage.readDetail(25),
        Cached(value: updated, fetchedAt: now),
      );
    });
  });

  group('search', () {
    setUp(() async {
      await storage.writePage(
        offset: 0,
        limit: 3,
        page: StoredPage(
          items: [pokemon(122, 'mr-mime'), pokemon(25, 'pikachu'), pokemon(1)],
          hasMore: true,
        ),
      );
    });

    test('finds nothing for a blank query', () async {
      // Act & Assert
      expect(await storage.search('  '), isEmpty);
    });

    test('finds by part of the name, ignoring case', () async {
      // Act & Assert
      expect(await storage.search('PIKA'), [pokemon(25, 'pikachu')]);
    });

    test('matches spaces with the dashes of names', () async {
      // Act & Assert
      expect(await storage.search('mr mime'), [pokemon(122, 'mr-mime')]);
    });

    test('finds by id', () async {
      // Act & Assert
      expect(await storage.search('1'), [pokemon(1)]);
    });

    test('takes % and _ literally', () async {
      // Act & Assert
      expect(await storage.search('%'), isEmpty);
      expect(await storage.search('_'), isEmpty);
    });

    test('looks in details and favorites, once per pokemon', () async {
      // Arrange
      await storage.writeDetail(detail(id: 26, name: 'raichu'));
      await storage.addFavorite(pokemon(172, 'pichu'));
      await storage.addFavorite(pokemon(25, 'pikachu'));

      // Act & Assert
      expect(await storage.search('chu'), [
        pokemon(25, 'pikachu'),
        StoredPokemon(
          id: 26,
          name: 'raichu',
          imageUrl: detail(id: 26).imageUrl,
        ),
        pokemon(172, 'pichu'),
      ]);
    });

    test('returns at most limit results, sorted by id', () async {
      // Act & Assert
      expect(await storage.search('i', limit: 2), [
        pokemon(25, 'pikachu'),
        pokemon(122, 'mr-mime'),
      ]);
    });
  });

  group('favorites', () {
    test('emits the favorites sorted by id each time they change', () async {
      // Arrange
      final emitted = expectLater(
        storage.watchFavorites(),
        emitsInOrder([
          isEmpty,
          [pokemon(25)],
          [pokemon(1), pokemon(25)],
          [pokemon(1)],
        ]),
      );

      // Act
      await pumpEventQueue();
      await storage.addFavorite(pokemon(25));
      await pumpEventQueue();
      await storage.addFavorite(pokemon(1));
      await pumpEventQueue();
      await storage.removeFavorite(25);

      // Assert
      await emitted;
    });

    test('keeps one favorite when it is added twice', () async {
      // Arrange
      await storage.addFavorite(pokemon(25));

      // Act
      await storage.addFavorite(pokemon(25, 'renamed'));

      // Assert
      expect(await storage.watchFavorites().first, [pokemon(25, 'renamed')]);
    });
  });

  group('species', () {
    test('reads null for a species that was never saved', () async {
      // Act & Assert
      expect(await storage.readSpecies(25), isNull);
    });

    test('reads back a saved species, with when it was saved', () async {
      // Arrange
      await storage.writeSpecies(species());

      // Act & Assert
      expect(
        await storage.readSpecies(25),
        Cached(value: species(), fetchedAt: now),
      );
    });

    test('replaces a saved species', () async {
      // Arrange
      await storage.writeSpecies(species());
      now = now.add(const Duration(days: 1));
      final updated = species(genus: 'Pokémon Eléctrico');

      // Act
      await storage.writeSpecies(updated);

      // Assert
      expect(
        await storage.readSpecies(25),
        Cached(value: updated, fetchedAt: now),
      );
    });
  });

  group('abilities', () {
    test('reads null for an ability that was never saved', () async {
      // Act & Assert
      expect(await storage.readAbility('static'), isNull);
    });

    test('reads back a saved ability, with when it was saved', () async {
      // Arrange
      await storage.writeAbility(ability());
      await storage.writeAbility(ability(name: 'lightning-rod'));

      // Act & Assert
      expect(
        await storage.readAbility('static'),
        Cached(value: ability(), fetchedAt: now),
      );
    });

    test('replaces a saved ability', () async {
      // Arrange
      await storage.writeAbility(ability());
      final updated = ability(spanishName: 'Estática');

      // Act
      await storage.writeAbility(updated);

      // Assert
      expect((await storage.readAbility('static'))!.value, updated);
    });
  });

  group('clearCache', () {
    test('deletes the cache but keeps the favorites', () async {
      // Arrange
      await storage.writePage(
        offset: 0,
        limit: 1,
        page: StoredPage(items: [pokemon(1)], hasMore: true),
      );
      await storage.writeDetail(detail());
      await storage.writeSpecies(species());
      await storage.writeAbility(ability());
      await storage.addFavorite(pokemon(25));

      // Act
      await storage.clearCache();

      // Assert
      expect(await storage.readPage(offset: 0, limit: 1), isNull);
      expect(await storage.readDetail(25), isNull);
      expect(await storage.readSpecies(25), isNull);
      expect(await storage.readAbility('static'), isNull);
      expect(await storage.search('pokemon-1'), isEmpty);
      expect(await storage.watchFavorites().first, [pokemon(25)]);
    });
  });
}
