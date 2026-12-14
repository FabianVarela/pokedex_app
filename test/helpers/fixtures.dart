import 'package:pokedex_domain/pokedex_domain.dart';

PokemonSummary summary(int id, {String? name}) {
  return PokemonSummary(
    id: id,
    name: name ?? 'pokemon-$id',
    imageUrl: 'https://sprites/$id.png',
  );
}

PokemonPage page(List<int> ids, {bool hasMore = true}) {
  return PokemonPage(
    items: [for (final id in ids) summary(id)],
    hasMore: hasMore,
  );
}

PokemonDetail detail(int id, {double heightInMeters = 0.4, String? cryUrl}) {
  return PokemonDetail(
    summary: summary(id),
    artworkUrl: 'https://artwork/$id.png',
    heightInMeters: heightInMeters,
    weightInKilograms: 6,
    baseExperience: 112,
    types: const [.electric],
    stats: const [PokemonStat(kind: .hp, value: 35)],
    abilities: const [PokemonAbility(name: 'static', isHidden: false)],
    cryUrl: cryUrl,
  );
}

PokedexEntry entry({
  String languageCode = 'es',
  String? genus = 'Pokémon Ratón',
  String? description = 'Guarda electricidad en sus mejillas.',
}) {
  return PokedexEntry(
    languageCode: languageCode,
    name: 'Pikachu',
    genus: genus,
    description: description,
    abilityNames: const {'static': 'Elec. Estática'},
  );
}
