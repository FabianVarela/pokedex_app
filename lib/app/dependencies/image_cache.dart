import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// The cache of the Pokémon images: they rarely change, so they are kept a
/// month and shown offline.
BaseCacheManager createPokemonImageCache() {
  return CacheManager(
    Config(
      'pokedex_images',
      stalePeriod: const Duration(days: 30),
      maxNrOfCacheObjects: 2000,
    ),
  );
}
