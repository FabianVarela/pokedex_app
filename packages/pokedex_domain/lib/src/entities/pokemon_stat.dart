import 'package:equatable/equatable.dart';

/// The base stats every Pokémon has.
enum PokemonStatKind {
  hp,
  attack,
  defense,
  specialAttack,
  specialDefense,
  speed,
}

/// The base value of one stat.
final class const PokemonStat({
  /// Which stat this is.
  required final PokemonStatKind kind,

  /// The base value, from 1 to [maxValue].
  required final int value,
}) extends Equatable {
  /// The highest base value a stat can have.
  static const maxValue = 255;

  @override
  List<Object?> get props => [kind, value];
}
