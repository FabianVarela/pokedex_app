import 'package:equatable/equatable.dart';

/// The stored detail of a Pokémon.
final class const StoredPokemonDetail({
  required final int id,
  required final String name,
  required final String imageUrl,
  required final String? artworkUrl,
  required final double heightInMeters,
  required final double weightInKilograms,
  required final int? baseExperience,
  required final List<String> types,
  required final Map<String, int> stats,
  required final Map<String, bool> abilities,
  final int? speciesId,
  final String? cryUrl,
}) extends Equatable {
  @override
  List<Object?> get props => [
    id,
    name,
    imageUrl,
    artworkUrl,
    heightInMeters,
    weightInKilograms,
    baseExperience,
    types,
    stats,
    abilities,
    speciesId,
    cryUrl,
  ];
}
