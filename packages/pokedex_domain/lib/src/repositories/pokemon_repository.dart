import 'package:pokedex_domain/src/either/either.dart';
import 'package:pokedex_domain/src/entities/pokemon_detail.dart';
import 'package:pokedex_domain/src/entities/pokemon_page.dart';
import 'package:pokedex_domain/src/entities/pokemon_summary.dart';
import 'package:pokedex_domain/src/failures/failure.dart';

/// Access to the Pokémon, online and offline.
///
/// [getPage] and [getDetail] show what is stored first and refresh it after.
/// Their streams close after at most two events:
///
/// 1. The stored data, if there is any.
/// 2. The remote data, if the stored one is missing or expired, or if
///    `forceRefresh` is set. When the request fails this is a [Left], and the
///    data of the first event, if any, is still good to show.
abstract interface class PokemonRepository {
  /// Gets [limit] Pokémon of the list, skipping the first [offset].
  Stream<Either<Failure, PokemonPage>> getPage({
    required int offset,
    required int limit,
    bool forceRefresh = false,
  });

  /// Gets the detail of the Pokémon with the given [id].
  Stream<Either<Failure, PokemonDetail>> getDetail({
    required int id,
    bool forceRefresh = false,
  });

  /// Searches by name or number among the stored Pokémon.
  ///
  /// The API has no search, so a Pokémon that was never loaded is not found.
  Future<Either<Failure, List<PokemonSummary>>> searchStored(String query);
}
