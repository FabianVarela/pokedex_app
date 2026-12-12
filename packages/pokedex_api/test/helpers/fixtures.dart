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
  };
}
