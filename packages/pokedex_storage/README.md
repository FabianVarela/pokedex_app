# pokedex_storage

Caché offline de la Pokédex con [Drift](https://drift.simonbinder.eu/): un archivo SQLite en móvil y SQLite en
WebAssembly en web.

Se abre con `openPokedexStorage()` y expone `PokedexStorage` con modelos propios (`StoredPokemon`, `StoredPage`,
`StoredPokemonDetail`, `Cached<T>`). Drift no sale de este paquete.

## Qué guarda

| Tabla             | Contenido                                               | Se borra con `clearCache` o al subir el esquema |
|-------------------|---------------------------------------------------------|-------------------------------------------------|
| `list_entries`    | Pokémon del listado, por posición                       | Sí                                              |
| `list_pages`      | Páginas guardadas, `hasMore` y `fetchedAt`              | Sí                                              |
| `pokemon_details` | Detalles abiertos; tipos, stats y habilidades como JSON | Sí                                              |
| `favorites`       | Favoritos del usuario                                   | No                                              |

- **Frescura:** cada lectura devuelve `Cached<T>` con su `fetchedAt`. El TTL lo decide `pokedex_repository`; este
  paquete solo guarda y lee.
- **Páginas completas:** una página solo se lee si tiene fila en `list_pages`, que se escribe en la misma transacción
  que sus ítems. Así nunca se muestra una página a medias.
- **Versionado:** al subir `schemaVersion` se borran y recrean las tablas de caché, porque reconstruirlas desde la API
  siempre es correcto. Los favoritos se conservan.
- **Búsqueda local:** busca por nombre (los espacios coinciden con los guiones, `mr mime` → `mr-mime`) o por número, en
  listado, detalles y favoritos.

## Web

La app debe servir `sqlite3.wasm` y `drift_worker.js` en `web/`. El `.wasm` tiene que salir del mismo release que el
paquete `sqlite3` resuelto en `pubspec.lock`.

## Desarrollo

La cobertura excluye el código generado, las definiciones de tablas (drift las lee al generar código y nunca se
ejecutan) y `connection.dart`, que abre la base real de cada plataforma.

```sh
dart run build_runner build   # regenera pokedex_database.g.dart
very_good test --min-coverage 100 --exclude-coverage "**/*.g.dart lib/src/database/tables.dart lib/src/database/connection.dart"
```
