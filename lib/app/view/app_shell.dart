import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/widgets/responsive_layout.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The frame of the tabs: the Pokédex and the favorites.
///
/// Phones get a navigation bar at the bottom; tablets, the web and desktop
/// a navigation rail on the side. Each tab keeps its own screens and scroll
/// while the other one is shown.
class AppShell extends StatelessWidget {
  const new({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: (context) => Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: _goToTab,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.catching_pokemon),
              label: context.l10n.navigationPokedex,
            ),
            NavigationDestination(
              icon: const Icon(Icons.favorite_border),
              selectedIcon: const Icon(Icons.favorite),
              label: context.l10n.navigationFavorites,
            ),
          ],
        ),
      ),
      tablet: (context) => Scaffold(
        body: Row(
          children: <Widget>[
            SafeArea(
              right: false,
              child: NavigationRail(
                selectedIndex: navigationShell.currentIndex,
                onDestinationSelected: _goToTab,
                labelType: .all,
                destinations: [
                  NavigationRailDestination(
                    icon: const Icon(Icons.catching_pokemon),
                    label: Text(context.l10n.navigationPokedex),
                  ),
                  NavigationRailDestination(
                    icon: const Icon(Icons.favorite_border),
                    selectedIcon: const Icon(Icons.favorite),
                    label: Text(context.l10n.navigationFavorites),
                  ),
                ],
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      ),
    );
  }

  void _goToTab(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
