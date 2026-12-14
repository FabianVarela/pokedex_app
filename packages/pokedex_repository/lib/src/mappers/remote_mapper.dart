import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

/// The API names of the stats, which are not valid Dart names.
const Map<String, PokemonStatKind> _statKindsByApiName = {
  'hp': PokemonStatKind.hp,
  'attack': PokemonStatKind.attack,
  'defense': PokemonStatKind.defense,
  'special-attack': PokemonStatKind.specialAttack,
  'special-defense': PokemonStatKind.specialDefense,
  'speed': PokemonStatKind.speed,
};

/// Translates a page of the API to the domain.
extension PokemonListResponseMapper on PokemonListResponse {
  PokemonPage toDomain() {
    return PokemonPage(
      items: [
        for (final resource in results)
          PokemonSummary(
            id: resource.id,
            name: resource.name,
            imageUrl: PokeApiSprites.thumbnail(resource.id),
          ),
      ],
      hasMore: hasNext,
    );
  }
}

/// Translates a detail of the API to the domain.
extension PokemonDetailResponseMapper on PokemonDetailResponse {
  /// Converts decimeters and hectograms to meters and kilograms. Types the app
  /// does not know become [PokemonType.unknown], and unknown stats are
  /// dropped.
  PokemonDetail toDomain() {
    return PokemonDetail(
      summary: PokemonSummary(
        id: id,
        name: name,
        imageUrl: spriteUrl ?? PokeApiSprites.thumbnail(id),
      ),
      artworkUrl: artworkUrl,
      heightInMeters: height / 10,
      weightInKilograms: weight / 10,
      baseExperience: baseExperience,
      types: [for (final type in types) pokemonTypeFromName(type)],
      stats: [
        for (final stat in stats)
          if (_statKindsByApiName[stat.name] case final kind?)
            PokemonStat(kind: kind, value: stat.baseStat),
      ],
      abilities: [
        for (final ability in abilities)
          PokemonAbility(name: ability.name, isHidden: ability.isHidden),
      ],
      cryUrl: cryUrl,
    );
  }
}

/// Translates a species of the API to storage, which keeps it as it is.
extension PokemonSpeciesResponseMapper on PokemonSpeciesResponse {
  StoredSpecies toStored() {
    return StoredSpecies(
      id: id,
      names: names,
      genera: genera,
      flavorTexts: flavorTexts,
    );
  }
}

/// Translates an ability of the API to storage, which keeps it as it is.
extension AbilityResponseMapper on AbilityResponse {
  StoredAbility toStored() => StoredAbility(name: name, names: names);
}

/// The type with the given [name], or [PokemonType.unknown].
PokemonType pokemonTypeFromName(String name) {
  return PokemonType.values.asNameMap()[name] ?? PokemonType.unknown;
}
