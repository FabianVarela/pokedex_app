import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// The cache of the Pokémon cries: they rarely change, so they are kept a
/// month and played offline.
BaseCacheManager createPokemonCryCache() {
  return CacheManager(
    Config(
      'pokedex_cries',
      stalePeriod: const Duration(days: 30),
      maxNrOfCacheObjects: 500,
    ),
  );
}
