import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:pokedex_storage/src/database/pokedex_database.dart';
import 'package:pokedex_storage/src/pokedex_storage.dart';

/// Opens the storage of the app on its database.
PokedexStorage openPokedexStorage() {
  return PokedexStorage(PokedexDatabase(openConnection()));
}

/// Opens the database of the app: a file on mobile, in a background isolate,
/// and SQLite compiled to WebAssembly on the web, stored in OPFS or IndexedDB.
///
/// On the web, `sqlite3.wasm` and `drift_worker.js` must be in the `web/`
/// folder of the app.
QueryExecutor openConnection() {
  return driftDatabase(
    name: 'pokedex',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
