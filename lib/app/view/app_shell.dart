import 'package:duo_kit/duo_kit.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_app/app/widgets/responsive_layout.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The frame of the tabs: the Pokédex and the favorites.
///
/// Phones get a navigation bar at the bottom; tablets, the web and desktop
/// a navigation rail on the side. Where the system keeps a strip on one
/// side, as on iPhone Duo, the rail goes in that strip. Each tab keeps its
/// own screens and scroll while the other one is shown.
class AppShell extends StatelessWidget {
  const new({required this.navigationShell, super.key});

  /// The height below which the rail in the strip of the system shows only
  /// its icons, as the camera and the status take part of it.
  static const _railLabelsHeight = 600.0;

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = navigationShell.currentIndex;

    if (context.hasSystemStrip) {
      return Scaffold(
        resizeToAvoidBottomInset: false,
        body: FoldScaffold(
          body: navigationShell,
          navigationBuilder: (context, placement) => switch (placement) {
            .bottom => _BottomBar(
              selectedIndex: selectedIndex,
              onSelected: _goToTab,
            ),
            .left || .right => _Rail(
              selectedIndex: selectedIndex,
              onSelected: _goToTab,
              hasLabels: MediaQuery.sizeOf(context).height >= _railLabelsHeight,
            ),
          },
        ),
      );
    }

    return ResponsiveLayout(
      mobile: (_) => Scaffold(
        body: navigationShell,
        bottomNavigationBar: _BottomBar(
          selectedIndex: selectedIndex,
          onSelected: _goToTab,
        ),
      ),
      tablet: (_) => Scaffold(
        body: Row(
          children: <Widget>[
            _Rail(selectedIndex: selectedIndex, onSelected: _goToTab),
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

class _BottomBar extends StatelessWidget {
  const new({required this.selectedIndex, required this.onSelected});

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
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
    );
  }
}

class _Rail extends StatelessWidget {
  const new({
    required this.selectedIndex,
    required this.onSelected,
    this.hasLabels = true,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool hasLabels;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      right: false,
      child: NavigationRail(
        selectedIndex: selectedIndex,
        onDestinationSelected: onSelected,
        labelType: hasLabels ? .all : .none,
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
    );
  }
}
