import 'dart:async';

import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/src/mappers/local_mapper.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

/// A [FavoritesRepository] that keeps the favorites on the device only.
class LocalFavoritesRepository implements FavoritesRepository {
  new({required this._storage});

  final PokedexStorage _storage;

  @override
  Stream<Either<Failure, List<PokemonSummary>>> watchFavorites() {
    return _storage.watchFavorites().transform(
      StreamTransformer.fromHandlers(
        handleData: (favorites, sink) {
          sink.add(Right([for (final item in favorites) item.toDomain()]));
        },
        handleError: (_, _, sink) => sink.add(const Left(CacheFailure())),
      ),
    );
  }

  @override
  Future<Either<Failure, void>> setFavorite(
    PokemonSummary pokemon, {
    required bool isFavorite,
  }) async {
    try {
      if (isFavorite) {
        await _storage.addFavorite(pokemon.toStored());
      } else {
        await _storage.removeFavorite(pokemon.id);
      }
      return const Right(null);
    } on Exception {
      return const Left(CacheFailure());
    }
  }
}
