import 'package:equatable/equatable.dart';

/// An ability a Pokémon can have.
final class const PokemonAbility({
  /// The name as the API returns it, such as `lightning-rod`.
  required final String name,

  /// Whether it is a hidden ability.
  required final bool isHidden,
}) extends Equatable {
  @override
  List<Object?> get props => [name, isHidden];
}
