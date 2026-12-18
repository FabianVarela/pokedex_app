import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/responsive/app_breakpoints.dart';
import 'package:pokedex_app/app/router/app_routes.dart';
import 'package:pokedex_app/app/router/screen_page.dart';
import 'package:pokedex_app/app/view/app_shell.dart';
import 'package:pokedex_app/app/view/fold_shell.dart';
import 'package:pokedex_app/app/view/list_detail_shell.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/not_found/not_found.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';

/// The routes of the app. On the web they are the addresses in the browser,
/// so every screen can be opened from a link.
///
/// A [StatefulShellRoute] holds the two tabs, each with its own navigator,
/// so a tab keeps its screens while the other is shown. Inside each tab a
/// [ShellRoute] frames the list and its detail: on one pane the detail is
/// pushed over the list, and on two the frame keeps the list beside it.
///
/// A detail route only matches a valid id (see [AppRoutes.pokemonPattern]),
/// so `/pokemon/0` or `/pokemon/pikachu` match no route and go straight to
/// the error page, keeping the address the user typed.
abstract final class AppRouter {
  static GoRouter create({String initialLocation = AppRoutes.home}) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: <RouteBase>[
        StatefulShellRoute.indexedStack(
          builder: (context, _, navigationShell) {
            if (context.hasSystemStrip || context.isCover) {
              return FoldShell(navigationShell: navigationShell);
            }
            return AppShell(navigationShell: navigationShell);
          },
          branches: <StatefulShellBranch>[
            StatefulShellBranch(
              routes: <RouteBase>[
                ShellRoute(
                  builder: (_, state, child) => ListDetailShell(
                    selectedId: _getId(state),
                    list: const PokemonListPage(),
                    child: child,
                  ),
                  routes: <RouteBase>[
                    GoRoute(
                      path: AppRoutes.home,
                      pageBuilder: (_, state) => ScreenPage<void>(
                        key: state.pageKey,
                        child: const ListDetailHome(list: PokemonListPage()),
                      ),
                      routes: <RouteBase>[
                        GoRoute(
                          path: AppRoutes.pokemonPattern,
                          pageBuilder: (context, state) => ScreenPage<void>(
                            key: state.pageKey,
                            animated: !ListDetailScope.isTwoPaneOf(context),
                            child: PokemonDetailPage(
                              key: ValueKey(state.matchedLocation),
                              id: _getId(state)!,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                ShellRoute(
                  builder: (_, state, child) => ListDetailShell(
                    selectedId: _getId(state),
                    list: const FavoritesView(),
                    child: child,
                  ),
                  routes: <RouteBase>[
                    GoRoute(
                      path: AppRoutes.favorites,
                      pageBuilder: (_, state) => ScreenPage<void>(
                        key: state.pageKey,
                        child: const ListDetailHome(list: FavoritesView()),
                      ),
                      routes: <RouteBase>[
                        GoRoute(
                          path: AppRoutes.pokemonPattern,
                          pageBuilder: (context, state) => ScreenPage<void>(
                            key: state.pageKey,
                            animated: !ListDetailScope.isTwoPaneOf(context),
                            child: PokemonDetailPage(
                              key: ValueKey(state.matchedLocation),
                              id: _getId(state)!,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
      errorPageBuilder: (_, state) {
        return ScreenPage<void>(
          key: state.pageKey,
          child: const NotFoundPage(),
        );
      },
    );
  }

  static int? _getId(GoRouterState state) {
    return int.tryParse(state.pathParameters[AppRoutes.idParameter] ?? '');
  }
}
