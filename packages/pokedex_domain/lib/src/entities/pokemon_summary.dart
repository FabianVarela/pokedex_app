import 'package:equatable/equatable.dart';

/// The minimum data needed to show a Pokémon in a list.
final class const PokemonSummary({
  /// The identifier, which is also the National Pokédex number for the
  /// default forms.
  required final int id,

  /// The name as the API returns it, such as `mr-mime`.
  required final String name,

  /// The URL of the thumbnail.
  required final String imageUrl,
}) extends Equatable {
  @override
  List<Object?> get props => [id, name, imageUrl];
}
