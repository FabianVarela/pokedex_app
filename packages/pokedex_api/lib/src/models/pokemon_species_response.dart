import 'package:equatable/equatable.dart';
import 'package:pokedex_api/src/models/localized_texts.dart';

/// The fields of `GET /pokemon-species/{id}` the app uses, each by language
/// code, such as `es`.
///
/// A species groups the forms of a Pokémon: Deoxys and its Attack Forme,
/// `/pokemon/386` and `/pokemon/10001`, are both species 386.
final class const PokemonSpeciesResponse({
  required final int id,

  /// The name, such as `Pikachu`.
  required final Map<String, String> names,

  /// The category, such as `Mouse Pokémon`.
  required final Map<String, String> genera,

  /// The entry of the most recent game, as the API sends it, with the line
  /// and page breaks of the game's text box.
  required final Map<String, String> flavorTexts,
}) extends Equatable {
  /// Throws a [FormatException] if [json] has another shape.
  factory fromJson(Object? json) {
    if (json case {
      'id': final int id,
      'names': final List<Object?> names,
      'genera': final List<Object?> genera,
      'flavor_text_entries': final List<Object?> flavorTexts,
    }) {
      return PokemonSpeciesResponse(
        id: id,
        names: readLocalizedTexts(names, 'name'),
        genera: readLocalizedTexts(genera, 'genus'),
        flavorTexts: readLocalizedTexts(flavorTexts, 'flavor_text'),
      );
    }
    throw FormatException('Invalid pokemon species', json);
  }

  @override
  List<Object?> get props => [id, names, genera, flavorTexts];
}
