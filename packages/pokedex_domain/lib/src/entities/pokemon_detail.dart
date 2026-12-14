import 'package:equatable/equatable.dart';
import 'package:pokedex_domain/src/entities/pokemon_ability.dart';
import 'package:pokedex_domain/src/entities/pokemon_stat.dart';
import 'package:pokedex_domain/src/entities/pokemon_summary.dart';
import 'package:pokedex_domain/src/entities/pokemon_type.dart';

/// Everything the detail screen shows about a Pokémon.
final class const PokemonDetail({
  /// The data it shares with the list.
  required final PokemonSummary summary,

  /// The URL of the full size artwork, when the API has one.
  required final String? artworkUrl,

  /// The height in meters.
  required final double heightInMeters,

  /// The weight in kilograms.
  required final double weightInKilograms,

  /// The experience gained for defeating it, when it is known.
  required final int? baseExperience,

  /// One or two types, the primary one first.
  required final List<PokemonType> types,

  /// The base stats.
  required final List<PokemonStat> stats,

  /// The abilities it can have.
  required final List<PokemonAbility> abilities,

  /// The URL of its cry, an Ogg Vorbis file, when the API has one.
  final String? cryUrl,
}) extends Equatable {
  @override
  List<Object?> get props => [
    summary,
    artworkUrl,
    heightInMeters,
    weightInKilograms,
    baseExperience,
    types,
    stats,
    abilities,
    cryUrl,
  ];
}
