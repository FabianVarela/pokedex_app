import 'package:mocktail/mocktail.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

class MockPokeApiClient extends Mock implements PokeApiClient;

class MockPokedexStorage extends Mock implements PokedexStorage;

void registerStorageFallbacks() {
  registerFallbackValue(const StoredPage(items: [], hasMore: false));
  registerFallbackValue(storedDetail());
  registerFallbackValue(storedPokemon(1));
}

PokemonListResponse listResponse({bool hasNext = true}) {
  return PokemonListResponse(
    count: 1351,
    hasNext: hasNext,
    results: const [
      NamedResource(id: 1, name: 'bulbasaur'),
      NamedResource(id: 2, name: 'ivysaur'),
    ],
  );
}

PokemonPage domainPage({bool hasMore = true}) {
  return PokemonPage(
    items: [
      PokemonSummary(
        id: 1,
        name: 'bulbasaur',
        imageUrl: PokeApiSprites.thumbnail(1),
      ),
      PokemonSummary(
        id: 2,
        name: 'ivysaur',
        imageUrl: PokeApiSprites.thumbnail(2),
      ),
    ],
    hasMore: hasMore,
  );
}

PokemonDetailResponse detailResponse({
  String? spriteUrl = 'https://sprites/25.png',
  List<String> types = const ['electric'],
  List<PokemonStatResponse> stats = const [
    PokemonStatResponse(name: 'hp', baseStat: 35),
    PokemonStatResponse(name: 'special-attack', baseStat: 50),
  ],
}) {
  return PokemonDetailResponse(
    id: 25,
    name: 'pikachu',
    height: 4,
    weight: 60,
    baseExperience: 112,
    types: types,
    stats: stats,
    abilities: const [
      PokemonAbilityResponse(name: 'static', isHidden: false),
      PokemonAbilityResponse(name: 'lightning-rod', isHidden: true),
    ],
    spriteUrl: spriteUrl,
    artworkUrl: 'https://artwork/25.png',
  );
}

PokemonDetail domainDetail({String name = 'pikachu'}) {
  return PokemonDetail(
    summary: PokemonSummary(
      id: 25,
      name: name,
      imageUrl: 'https://sprites/25.png',
    ),
    artworkUrl: 'https://artwork/25.png',
    heightInMeters: 0.4,
    weightInKilograms: 6,
    baseExperience: 112,
    types: const [PokemonType.electric],
    stats: const [
      PokemonStat(kind: PokemonStatKind.hp, value: 35),
      PokemonStat(kind: PokemonStatKind.specialAttack, value: 50),
    ],
    abilities: const [
      PokemonAbility(name: 'static', isHidden: false),
      PokemonAbility(name: 'lightning-rod', isHidden: true),
    ],
  );
}

StoredPokemonDetail storedDetail({String name = 'pikachu'}) {
  return StoredPokemonDetail(
    id: 25,
    name: name,
    imageUrl: 'https://sprites/25.png',
    artworkUrl: 'https://artwork/25.png',
    heightInMeters: 0.4,
    weightInKilograms: 6,
    baseExperience: 112,
    types: const ['electric'],
    stats: const {'hp': 35, 'specialAttack': 50},
    abilities: const {'static': false, 'lightning-rod': true},
  );
}

StoredPokemon storedPokemon(int id, [String? name]) {
  return StoredPokemon(
    id: id,
    name: name ?? 'pokemon-$id',
    imageUrl: 'https://sprites/$id.png',
  );
}

PokemonSummary summary(int id, [String? name]) {
  return PokemonSummary(
    id: id,
    name: name ?? 'pokemon-$id',
    imageUrl: 'https://sprites/$id.png',
  );
}
