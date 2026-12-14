import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/src/mappers/remote_mapper.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

/// Translates a stored Pokémon to the domain.
extension StoredPokemonMapper on StoredPokemon {
  PokemonSummary toDomain() {
    return PokemonSummary(id: id, name: name, imageUrl: imageUrl);
  }
}

/// Translates a Pokémon of the domain to storage.
extension PokemonSummaryMapper on PokemonSummary {
  StoredPokemon toStored() {
    return StoredPokemon(id: id, name: name, imageUrl: imageUrl);
  }
}

/// Translates a stored page to the domain.
extension StoredPageMapper on StoredPage {
  PokemonPage toDomain() {
    return PokemonPage(
      items: [for (final item in items) item.toDomain()],
      hasMore: hasMore,
    );
  }
}

/// Translates a page of the domain to storage.
extension PokemonPageMapper on PokemonPage {
  StoredPage toStored() {
    return StoredPage(
      items: [for (final item in items) item.toStored()],
      hasMore: hasMore,
    );
  }
}

/// Translates a stored detail to the domain.
extension StoredPokemonDetailMapper on StoredPokemonDetail {
  /// Stats saved by a version of the app that knew more of them are dropped.
  PokemonDetail toDomain() {
    final statKinds = PokemonStatKind.values.asNameMap();
    return PokemonDetail(
      summary: PokemonSummary(id: id, name: name, imageUrl: imageUrl),
      artworkUrl: artworkUrl,
      heightInMeters: heightInMeters,
      weightInKilograms: weightInKilograms,
      baseExperience: baseExperience,
      types: [for (final type in types) pokemonTypeFromName(type)],
      stats: [
        for (final MapEntry(:key, :value) in stats.entries)
          if (statKinds[key] case final kind?)
            PokemonStat(kind: kind, value: value),
      ],
      abilities: [
        for (final MapEntry(:key, :value) in abilities.entries)
          PokemonAbility(name: key, isHidden: value),
      ],
      cryUrl: cryUrl,
    );
  }
}

/// Translates a detail of the domain to storage.
extension PokemonDetailMapper on PokemonDetail {
  StoredPokemonDetail toStored({int? speciesId}) {
    return StoredPokemonDetail(
      id: summary.id,
      name: summary.name,
      imageUrl: summary.imageUrl,
      artworkUrl: artworkUrl,
      heightInMeters: heightInMeters,
      weightInKilograms: weightInKilograms,
      baseExperience: baseExperience,
      types: [for (final type in types) type.name],
      stats: {for (final stat in stats) stat.kind.name: stat.value},
      abilities: {
        for (final ability in abilities) ability.name: ability.isHidden,
      },
      speciesId: speciesId,
      cryUrl: cryUrl,
    );
  }
}
