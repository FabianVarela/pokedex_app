import 'package:pokedex_domain/src/either/either.dart';
import 'package:pokedex_domain/src/entities/pokedex_entry.dart';
import 'package:pokedex_domain/src/failures/failure.dart';

/// Access to the Pokédex entries, online and offline.
///
/// Like the Pokémon, an entry shows what is stored first and refreshes it
/// after, in a stream that closes after at most two events.
abstract interface class PokedexEntryRepository {
  /// Gets the entry of the Pokémon with the given [id] in the language of
  /// [languageCode], or in English when there is nothing in that language.
  Stream<Either<Failure, PokedexEntry>> getEntry({
    required int id,
    required String languageCode,
    bool forceRefresh = false,
  });
}
