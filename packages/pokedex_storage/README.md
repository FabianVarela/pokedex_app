# pokedex_storage

Offline cache of the Pokédex with [Drift](https://drift.simonbinder.eu/): a SQLite file on mobile and SQLite compiled
to WebAssembly on the web.

It opens with `openPokedexStorage()` and exposes `PokedexStorage` with its own models (`StoredPokemon`, `StoredPage`,
`StoredPokemonDetail`, `Cached<T>`). Drift does not leave this package.

## What it stores

| Table             | Contents                                           | Cleared by `clearCache` or a schema upgrade |
|-------------------|----------------------------------------------------|---------------------------------------------|
| `list_entries`    | Pokémon of the list, by position                   | Yes                                         |
| `list_pages`      | Stored pages, `hasMore` and `fetchedAt`            | Yes                                         |
| `pokemon_details` | Opened details; types, stats and abilities as JSON | Yes                                         |
| `favorites`       | The user's favorites                               | No                                          |

- **Freshness:** every read returns a `Cached<T>` with its `fetchedAt`. `pokedex_repository` decides the time to live;
  this package only writes and reads.
- **Whole pages:** a page is only read if it has a row in `list_pages`, which is written in the same transaction as its
  items. A half-saved page is never shown.
- **Versioning:** raising `schemaVersion` drops and recreates the cache tables, since rebuilding them from the API is
  always correct. The favorites are kept.
- **Local search:** by name (spaces match hyphens, `mr mime` → `mr-mime`) or by number, across the list, the details
  and the favorites.

## Web

The app must serve `sqlite3.wasm` and `drift_worker.js` from `web/`. The `.wasm` file has to come from the same release
as the `sqlite3` package resolved in `pubspec.lock`.

## Development

Coverage leaves out the generated code, the table definitions (Drift reads them to generate code and they never run)
and `connection.dart`, which opens the real database of each platform.

```sh
dart run build_runner build   # regenerates pokedex_database.g.dart
very_good test --min-coverage 100 --exclude-coverage "**/*.g.dart lib/src/database/tables.dart lib/src/database/connection.dart"
```
