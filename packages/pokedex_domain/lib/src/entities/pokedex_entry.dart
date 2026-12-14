import 'package:equatable/equatable.dart';

/// What the Pokédex tells about a Pokémon, in one language.
final class const PokedexEntry({
  /// The language the texts are in, such as `es`. When there is nothing in
  /// the language asked for, it is the language of the fallback, so the
  /// texts are read aloud with the right voice.
  required final String languageCode,

  /// The name, such as `Pikachu`.
  required final String name,

  /// The category, such as `Mouse Pokémon`, when there is one.
  required final String? genus,

  /// The entry of the most recent game, when there is one.
  required final String? description,

  /// The name of each ability by its API name, such as `static` to `Static`.
  required final Map<String, String> abilityNames,
}) extends Equatable {
  @override
  List<Object?> get props => [
    languageCode,
    name,
    genus,
    description,
    abilityNames,
  ];
}
