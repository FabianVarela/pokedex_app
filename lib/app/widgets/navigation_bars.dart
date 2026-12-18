import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The tabs in a bar at the bottom: phones and the cover of a foldable.
class AppBottomBar extends StatelessWidget {
  const new({
    required this.selectedIndex,
    required this.onSelected,
    this.isOnShell = false,
    this.trailing,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  /// Whether the bar lies on the red shell of the Pokédex, as on the cover
  /// display of a foldable, rather than on the surface.
  final bool isOnShell;

  /// Shown at the end of the bar.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final bar = NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
      destinations: <Widget>[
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
    if (!isOnShell) return bar;

    return PokedexShell(
      child: Row(
        children: <Widget>[
          Expanded(child: bar),
          if (trailing case final trailing?)
            SafeArea(
              top: false,
              child: Padding(
                padding: .symmetric(horizontal: context.appSpacing.md),
                child: trailing,
              ),
            ),
        ],
      ),
    );
  }
}

/// The tabs in a rail on the side: beyond phones, and in the strip of the
/// system on iPhone Duo.
class AppRail extends StatelessWidget {
  const new({
    required this.selectedIndex,
    required this.onSelected,
    this.hasLabels = true,
    this.isOnShell = false,
    this.trailing,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool hasLabels;

  /// Whether the rail lies on the red shell of the Pokédex, as on a
  /// foldable, rather than on the surface.
  final bool isOnShell;

  /// Shown at the bottom of the rail.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final rail = SafeArea(
      right: false,
      child: NavigationRail(
        selectedIndex: selectedIndex,
        onDestinationSelected: onSelected,
        labelType: hasLabels ? .all : .none,
        trailing: trailing,
        trailingAtBottom: true,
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
    if (!isOnShell) return rail;

    return PokedexShell(child: rail);
  }
}
