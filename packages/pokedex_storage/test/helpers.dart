import 'package:pokedex_storage/pokedex_storage.dart';

StoredPokemon pokemon(int id, [String? name]) => StoredPokemon(
  id: id,
  name: name ?? 'pokemon-$id',
  imageUrl: 'https://sprites/$id.png',
);

StoredPokemonDetail detail({
  int id = 25,
  String name = 'pikachu',
  String? artworkUrl = 'https://artwork/25.png',
  int? baseExperience = 112,
  int? speciesId = 25,
  String? cryUrl = 'https://cries/25.ogg',
}) => StoredPokemonDetail(
  id: id,
  name: name,
  imageUrl: 'https://sprites/$id.png',
  artworkUrl: artworkUrl,
  heightInMeters: 0.4,
  weightInKilograms: 6,
  baseExperience: baseExperience,
  types: const ['electric', 'flying'],
  stats: const {'hp': 35, 'speed': 90},
  abilities: const {'static': false, 'lightning-rod': true},
  speciesId: speciesId,
  cryUrl: cryUrl,
);

StoredSpecies species({int id = 25, String genus = 'Pokémon Ratón'}) =>
    StoredSpecies(
      id: id,
      names: const {'en': 'Pikachu', 'es': 'Pikachu'},
      genera: {'en': 'Mouse Pokémon', 'es': genus},
      flavorTexts: const {'en': 'It keeps its tail raised.'},
    );

StoredAbility ability({
  String name = 'static',
  String spanishName = 'Electricidad Estática',
}) => StoredAbility(name: name, names: {'en': 'Static', 'es': spanishName});
