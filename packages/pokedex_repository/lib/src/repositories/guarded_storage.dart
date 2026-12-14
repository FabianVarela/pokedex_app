/// Reads and writes of the local storage that never break a repository.
///
/// The local storage is a best effort: a read that fails or takes longer
/// than [storageTimeout] gives null, so the data comes from the API alone,
/// and a write that fails is dropped.
mixin GuardedStorage {
  /// How long a read or a write of the storage may take before it is given
  /// up. A database that never opens, as on a web server missing the SQLite
  /// files, must not freeze the app.
  Duration get storageTimeout;

  Future<T?> readSafely<T>(Future<T?> Function() read) async {
    try {
      return await read().timeout(storageTimeout);
    } on Exception {
      return null;
    }
  }

  Future<void> writeSafely(Future<void> Function() write) async {
    try {
      await write().timeout(storageTimeout);
    } on Exception {
      return;
    }
  }
}
