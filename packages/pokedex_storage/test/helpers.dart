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
);
