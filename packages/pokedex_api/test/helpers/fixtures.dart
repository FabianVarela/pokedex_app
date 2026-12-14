/// Trimmed answers of the PokéAPI, keeping the shape of the real ones.
abstract final class Fixtures {
  static Map<String, Object?> pokemonList({String? next = 'next-page'}) => {
    'count': 1351,
    'next': next,
    'previous': null,
    'results': [
      {'name': 'bulbasaur', 'url': 'https://pokeapi.co/api/v2/pokemon/1/'},
      {'name': 'ivysaur', 'url': 'https://pokeapi.co/api/v2/pokemon/2/'},
    ],
  };

  static Map<String, Object?> pokemonDetail() => {
    'id': 25,
    'name': 'pikachu',
    'base_experience': 112,
    'height': 4,
    'weight': 60,
    'moves': [<String, Object?>{}],
    'abilities': [
      {
        'is_hidden': true,
        'slot': 3,
        'ability': {'name': 'lightning-rod', 'url': '.../ability/31/'},
      },
      {
        'is_hidden': false,
        'slot': 1,
        'ability': {'name': 'static', 'url': '.../ability/9/'},
      },
    ],
    'types': [
      {
        'slot': 2,
        'type': {'name': 'flying', 'url': '.../type/3/'},
      },
      {
        'slot': 1,
        'type': {'name': 'electric', 'url': '.../type/13/'},
      },
    ],
    'stats': [
      {
        'base_stat': 35,
        'effort': 0,
        'stat': {'name': 'hp', 'url': '.../stat/1/'},
      },
      {
        'base_stat': 90,
        'effort': 2,
        'stat': {'name': 'speed', 'url': '.../stat/6/'},
      },
    ],
    'sprites': {
      'front_default': 'https://sprites/25.png',
      'other': {
        'official-artwork': {'front_default': 'https://artwork/25.png'},
      },
    },
    'species': {
      'name': 'pikachu',
      'url': 'https://pokeapi.co/api/v2/pokemon-species/25/',
    },
    'cries': {
      'latest': 'https://cries/latest/25.ogg',
      'legacy': 'https://cries/legacy/25.ogg',
    },
  };

  static Map<String, Object?> pokemonSpecies() => {
    'id': 25,
    'name': 'pikachu',
    'is_legendary': false,
    'names': [
      _localized('name', 'Pikachu', 'en'),
      _localized('name', 'Pikachu', 'es'),
    ],
    'genera': [
      _localized('genus', 'Mouse Pokémon', 'en'),
      _localized('genus', 'Pokémon Ratón', 'es'),
    ],
    'flavor_text_entries': [
      _localized('flavor_text', 'When several of\nthese POKéMON', 'en'),
      _localized('flavor_text', 'It keeps its tail\fraised.', 'en'),
      _localized('flavor_text', 'Levanta la cola.', 'es'),
    ],
  };

  static Map<String, Object?> ability() => {
    'id': 9,
    'name': 'static',
    'is_main_series': true,
    'names': [
      _localized('name', 'Static', 'en'),
      _localized('name', 'Electricidad Estática', 'es'),
    ],
  };

  static Map<String, Object?> _localized(
    String field,
    String text,
    String language,
  ) => {
    field: text,
    'language': {'name': language, 'url': '.../language/1/'},
  };
}
