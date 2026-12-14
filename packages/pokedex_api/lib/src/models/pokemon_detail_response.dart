import 'package:equatable/equatable.dart';
import 'package:pokedex_api/src/models/named_resource.dart';

/// The fields of `GET /pokemon/{id}` the app uses.
///
/// The API sends much more, such as every move; it is dropped here so it is
/// neither kept in memory nor stored.
final class const PokemonDetailResponse({
  required final int id,
  required final String name,

  /// In decimeters, as the API sends it.
  required final int height,

  /// In hectograms, as the API sends it.
  required final int weight,
  required final int? baseExperience,

  /// The names of the types, sorted by slot.
  required final List<String> types,
  required final List<PokemonStatResponse> stats,

  /// Sorted by slot.
  required final List<PokemonAbilityResponse> abilities,
  required final String? spriteUrl,
  required final String? artworkUrl,

  /// The species it belongs to, which has its Pokédex entry.
  final int? speciesId,

  /// The URL of its latest cry, an Ogg Vorbis file.
  final String? cryUrl,
}) extends Equatable {
  /// Throws a [FormatException] if [json] has another shape.
  factory fromJson(Object? json) {
    if (json case {
      'id': final int id,
      'name': final String name,
      'height': final int height,
      'weight': final int weight,
      'types': final List<Object?> types,
      'stats': final List<Object?> stats,
      'abilities': final List<Object?> abilities,
      'sprites': final Map<String, Object?> sprites,
    }) {
      return PokemonDetailResponse(
        id: id,
        name: name,
        height: height,
        weight: weight,
        baseExperience: switch (json['base_experience']) {
          final int value => value,
          _ => null,
        },
        types: _sortedBySlot(types, _readType),
        stats: stats.map(PokemonStatResponse.fromJson).toList(),
        abilities: _sortedBySlot(abilities, PokemonAbilityResponse.fromJson),
        spriteUrl: switch (sprites['front_default']) {
          final String url => url,
          _ => null,
        },
        artworkUrl: switch (sprites) {
          {
            'other': {'official-artwork': {'front_default': final String url}},
          } =>
            url,
          _ => null,
        },
        speciesId: switch (json['species']) {
          null => null,
          final species => NamedResource.fromJson(species).id,
        },
        cryUrl: switch (json['cries']) {
          {'latest': final String url} => url,
          _ => null,
        },
      );
    }
    throw FormatException('Invalid pokemon detail', json);
  }

  static String _readType(Object? json) {
    if (json case {'type': {'name': final String name}}) return name;
    throw FormatException('Invalid pokemon type', json);
  }

  static List<T> _sortedBySlot<T>(
    List<Object?> items,
    T Function(Object? json) read,
  ) {
    final slotted = [
      for (final item in items)
        if (item case {'slot': final int slot})
          (slot: slot, value: read(item))
        else
          throw FormatException('Missing slot', item),
    ]..sort((a, b) => a.slot.compareTo(b.slot));
    return [for (final item in slotted) item.value];
  }

  @override
  List<Object?> get props => [
    id,
    name,
    height,
    weight,
    baseExperience,
    types,
    stats,
    abilities,
    spriteUrl,
    artworkUrl,
    speciesId,
    cryUrl,
  ];
}

/// The base value of one stat, such as `{"base_stat": 35, "stat": {...}}`.
final class const PokemonStatResponse({
  required final String name,
  required final int baseStat,
}) extends Equatable {
  /// Throws a [FormatException] if [json] has another shape.
  factory fromJson(Object? json) {
    if (json case {
      'base_stat': final int baseStat,
      'stat': {'name': final String name},
    }) {
      return PokemonStatResponse(name: name, baseStat: baseStat);
    }
    throw FormatException('Invalid pokemon stat', json);
  }

  @override
  List<Object?> get props => [name, baseStat];
}

/// An ability, such as `{"is_hidden": false, "ability": {...}}`.
final class const PokemonAbilityResponse({
  required final String name,
  required final bool isHidden,
}) extends Equatable {
  /// Throws a [FormatException] if [json] has another shape.
  factory fromJson(Object? json) {
    if (json case {
      'is_hidden': final bool isHidden,
      'ability': {'name': final String name},
    }) {
      return PokemonAbilityResponse(name: name, isHidden: isHidden);
    }
    throw FormatException('Invalid pokemon ability', json);
  }

  @override
  List<Object?> get props => [name, isHidden];
}
