import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/view/not_found_page.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';

/// The routes of the app. On the web they are the addresses in the browser,
/// so every screen can be opened from a link.
abstract final class AppRouter {
  static const home = '/';

  static GoRouter create({String initialLocation = home}) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: [GoRoute(path: home, builder: (_, _) => const PokemonListPage())],
      errorBuilder: (_, _) => const NotFoundPage(),
    );
  }
}
