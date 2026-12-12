import 'package:equatable/equatable.dart';
import 'package:pokedex_domain/src/entities/pokemon_summary.dart';

/// One page of the Pokémon list.
final class const PokemonPage({
  /// The Pokémon of this page, in the order of the API.
  required final List<PokemonSummary> items,

  /// Whether there are more pages after this one.
  required final bool hasMore,
}) extends Equatable {
  @override
  List<Object?> get props => [items, hasMore];
}
