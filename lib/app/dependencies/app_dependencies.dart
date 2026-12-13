import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/pokedex_repository.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

/// The dependency graph of the app, layer by layer: the API client and the
/// storage first, then the repositories built from them.
///
/// The repositories are registered with their domain contract, so the
/// presentation layer reads a [PokemonRepository] and never Dio or Drift.
class AppDependencies extends StatelessWidget {
  const new({
    required this.child,
    this.openStorage = openPokedexStorage,
    super.key,
  });

  final Widget child;
  final PokedexStorage Function() openStorage;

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
        RepositoryProvider<PokemonRepository>(
          create: (context) => CachedPokemonRepository(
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
      ],
      child: child,
    );
  }
}
