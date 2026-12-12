import 'package:pokedex_domain/src/either/either.dart';
import 'package:pokedex_domain/src/entities/pokemon_summary.dart';
import 'package:pokedex_domain/src/failures/failure.dart';

/// Access to the favorite Pokémon, which only live on the device.
abstract interface class FavoritesRepository {
  /// Emits the favorites, and emits them again each time they change.
  Stream<Either<Failure, List<PokemonSummary>>> watchFavorites();

  /// Adds [pokemon] to the favorites, or removes it.
  Future<Either<Failure, void>> setFavorite(
    PokemonSummary pokemon, {
    required bool isFavorite,
  });
}
