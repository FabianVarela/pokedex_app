import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_app/app/audio/audio.dart';
import 'package:pokedex_app/app/dependencies/cry_cache.dart';
import 'package:pokedex_app/app/dependencies/image_cache.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/pokedex_repository.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

/// The dependency graph of the app, layer by layer: the API client, the
/// storage and the caches first, then the repositories and the audio built
/// from them.
///
/// The repositories are registered with their domain contract, so the
/// presentation layer reads a [PokemonRepository] and never Dio or Drift.
class AppDependencies extends StatelessWidget {
  const new({
    required this.child,
    this.openStorage = openPokedexStorage,
    this.createImageCache = createPokemonImageCache,
    this.createCryCache = createPokemonCryCache,
    super.key,
  });

  final Widget child;
  final PokedexStorage Function() openStorage;
  final BaseCacheManager Function() createImageCache;
  final BaseCacheManager Function() createCryCache;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<PokeApiClient>(
          create: (_) => PokeApiClient.create(
            interceptors: [
              if (kDebugMode)
                LogInterceptor(requestHeader: false, responseHeader: false),
            ],
          ),
        ),
        RepositoryProvider<PokedexStorage>(
          create: (_) => openStorage(),
          dispose: (storage) => storage.close(),
        ),
        RepositoryProvider<BaseCacheManager>(create: (_) => createImageCache()),
        RepositoryProvider<PokemonRepository>(
          create: (context) => CachedPokemonRepository(
            client: context.read<PokeApiClient>(),
            storage: context.read<PokedexStorage>(),
          ),
        ),
        RepositoryProvider<PokedexEntryRepository>(
          create: (context) => CachedPokedexEntryRepository(
            client: context.read<PokeApiClient>(),
            storage: context.read<PokedexStorage>(),
          ),
        ),
        RepositoryProvider<FavoritesRepository>(
          create: (context) {
            return LocalFavoritesRepository(
              storage: context.read<PokedexStorage>(),
            );
          },
        ),
        RepositoryProvider<PokedexVoice>(create: (_) => PokedexVoice()),
        RepositoryProvider<CryPlayer>(
          create: (_) => CryPlayer(cache: createCryCache()),
        ),
      ],
      child: child,
    );
  }
}
