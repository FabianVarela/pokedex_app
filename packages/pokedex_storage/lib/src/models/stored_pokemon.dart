import 'package:equatable/equatable.dart';

/// A Pokémon as the list and the favorites store it.
final class const StoredPokemon({
  required final int id,
  required final String name,
  required final String imageUrl,
}) extends Equatable {
  @override
  List<Object?> get props => [id, name, imageUrl];
}
