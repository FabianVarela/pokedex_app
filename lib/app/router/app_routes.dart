/// The addresses of the screens, shared by the router and the features
/// that navigate, so no feature depends on how the routes are built.
abstract final class AppRoutes {
  /// The list of Pokémon, the first tab.
  static const home = '/';

  /// The favorites, the second tab.
  static const favorites = '/favorites';

  /// The pattern of a detail route, relative to the list it opens from.
  static const pokemonPattern = 'pokemon/:id';

  /// The detail of the Pokémon with [id], opened from the list.
  static String pokemon(int id) => '/pokemon/$id';

  /// The detail of the Pokémon with [id], opened from the favorites.
  static String favorite(int id) => '$favorites/pokemon/$id';
}
