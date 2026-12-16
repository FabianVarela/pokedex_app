import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_app/app/view/fold_shell.dart';
import 'package:pokedex_app/app/widgets/navigation_bars.dart';
import 'package:pokedex_app/app/widgets/responsive_layout.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The frame of the tabs: the Pokédex and the favorites.
///
/// Phones get a navigation bar at the bottom; tablets, the web and desktop
/// a navigation rail on the side. On a foldable the navigation lies on the
/// red shell of the Pokédex, and where the system keeps a strip on one side,
/// as on iPhone Duo, the rail goes in that strip. Each tab keeps its own
/// screens and scroll while the other one is shown.
class AppShell extends StatelessWidget {
  const new({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = navigationShell.currentIndex;

    if (context.hasSystemStrip || context.isCover) {
      return FoldShell(navigationShell: navigationShell, onSelected: _goToTab);
    }

    return ResponsiveLayout(
      mobile: (_) => Scaffold(
        body: navigationShell,
        bottomNavigationBar: AppBottomBar(
          selectedIndex: selectedIndex,
          onSelected: _goToTab,
        ),
      ),
      tablet: (context) => Scaffold(
        body: Row(
          children: <Widget>[
            AppRail(
              selectedIndex: selectedIndex,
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
