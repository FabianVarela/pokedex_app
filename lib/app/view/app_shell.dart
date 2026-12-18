import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_app/app/widgets/navigation_bars.dart';
import 'package:pokedex_app/app/widgets/responsive_layout.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The frame of the tabs: the Pokédex and the favorites.
///
/// Phones get a navigation bar at the bottom; tablets, the web and desktop
/// a navigation rail on the side, which on an open foldable lies on the red
/// shell of the Pokédex. Each tab keeps its own screens and scroll while the
/// other one is shown.
///
/// The router shows `FoldShell` instead on iPhone Duo and on the cover
/// display of any foldable.
class AppShell extends StatelessWidget {
  const new({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: (_) => Scaffold(
        body: navigationShell,
        bottomNavigationBar: AppBottomBar(
          selectedIndex: navigationShell.currentIndex,
          onSelected: _goToTab,
        ),
      ),
      tablet: (context) => Scaffold(
        body: Row(
          children: <Widget>[
            AppRail(
              selectedIndex: navigationShell.currentIndex,
              onSelected: _goToTab,
              isOnShell: context.isFoldable,
            ),
            if (!context.isFoldable) const VerticalDivider(width: 1),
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
