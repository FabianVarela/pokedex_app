import 'package:equatable/equatable.dart';
import 'package:pokedex_storage/src/models/stored_pokemon.dart';

/// One stored page of the list.
final class const StoredPage({
  required final List<StoredPokemon> items,
  required final bool hasMore,
}) extends Equatable {
  @override
  List<Object?> get props => [items, hasMore];
}
