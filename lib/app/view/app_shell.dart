import 'package:duo_kit/duo_kit.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_app/app/widgets/pane_media_query.dart';
import 'package:pokedex_app/app/widgets/responsive_layout.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The frame of the tabs: the Pokédex and the favorites.
///
/// Phones get a navigation bar at the bottom; tablets, the web and desktop
/// a navigation rail on the side. Where the system keeps a strip on one
/// side, as on iPhone Duo, the rail goes in that strip, on the red shell of
/// the Pokédex. Each tab keeps its own screens and scroll while the other
/// one is shown.
class AppShell extends StatelessWidget {
  const new({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = navigationShell.currentIndex;

    if (context.hasSystemStrip) {
      return _StripShell(
        navigationShell: navigationShell,
        onSelected: _goToTab,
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

/// The tabs with the rail in the strip of the system.
///
/// On the cover display, with the device closed, the screen sits in its
/// frame on the red shell, and a switch in the strip closes the lid of the
/// Pokédex over it; tapping the lid or a tab opens it again, and so does
/// opening the device. The tabs keep their state when the frame comes and
/// goes, since go_router keys their shell.
class _StripShell extends StatefulWidget {
  const new({required this.navigationShell, required this.onSelected});

  /// The height below which the rail in the strip of the system shows only
  /// its icons, as the camera and the status take part of it.
  static const _railLabelsHeight = 600.0;

  final StatefulNavigationShell navigationShell;
  final ValueChanged<int> onSelected;

  @override
  State<_StripShell> createState() => _StripShellState();
}

class _StripShellState extends State<_StripShell> {
  var _isClosed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!context.isMobile) _isClosed = false;
  }

  @override
  Widget build(BuildContext context) {
    final canClose = context.isMobile;
    final page = widget.navigationShell;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : MotionTokens.medium;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: FoldScaffold(
        body: Stack(
          fit: .expand,
          children: <Widget>[
            ExcludeSemantics(
              excluding: _isClosed,
              child: canClose ? _CoverScreen(child: page) : page,
            ),
            AnimatedSwitcher(
              duration: duration,
              child: _isClosed
                  ? _Lid(onOpen: () => _setClosed(false))
                  : const SizedBox.shrink(),
            ),
          ],
        ),
        navigationBuilder: (context, placement) => switch (placement) {
          .bottom => _BottomBar(
            selectedIndex: widget.navigationShell.currentIndex,
            onSelected: _select,
          ),
          .left || .right => _Rail(
            selectedIndex: widget.navigationShell.currentIndex,
            onSelected: _select,
            hasLabels:
                MediaQuery.sizeOf(context).height >=
                _StripShell._railLabelsHeight,
            isOnShell: true,
            trailing: canClose
                ? _CloseSwitch(isClosed: _isClosed, onChanged: _setClosed)
                : null,
          ),
        },
      ),
    );
  }

  void _select(int index) {
    _setClosed(false);
    widget.onSelected(index);
  }

  void _setClosed(bool isClosed) {
    setState(() => _isClosed = isClosed);
  }
}

/// The screen of the cover display, in its frame on the red shell.
class _CoverScreen extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.appDevice.shell,
      child: SafeArea(
        child: Padding(
          padding: .all(context.appSpacing.xs),
          child: InsetScreen(child: PaneMediaQuery(child: child)),
        ),
      ),
    );
  }
}

class _Lid extends StatelessWidget {
  const new({required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.openPokedexLabel,
      child: GestureDetector(onTap: onOpen, child: const PokedexLid()),
    );
  }
}

class _CloseSwitch extends StatelessWidget {
  const new({required this.isClosed, required this.onChanged});

  final bool isClosed;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Column(
        mainAxisSize: .min,
        children: <Widget>[
          Switch(
            value: isClosed,
            onChanged: onChanged,
            activeThumbColor: context.appColors.onBrand,
            activeTrackColor: context.appDevice.lightYellow,
            inactiveThumbColor: context.appColors.onBrand,
            inactiveTrackColor: context.appDevice.shellEdge,
            trackOutlineColor: WidgetStatePropertyAll(
              context.appColors.onBrand,
            ),
          ),
          Text(
            context.l10n.closePokedexSwitch,
            style: TextTheme.of(context).labelMedium
                ?.copyWith(color: context.appColors.onBrand),
          ),
        ],
      ),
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
    this.isOnShell = false,
    this.trailing,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool hasLabels;

  /// Whether the rail lies on the red shell of the Pokédex, as in the strip
  /// of the system, rather than on the surface.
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

    final onShell = context.appColors.onBrand;
    final label = TextTheme.of(context).labelMedium?.copyWith(color: onShell);

    return ColoredBox(
      color: context.appDevice.shell,
      child: NavigationRailTheme(
        data: NavigationRailTheme.of(context).copyWith(
          backgroundColor: context.appDevice.shell,
          indicatorColor: onShell.withValues(alpha: 0.2),
          selectedIconTheme: IconThemeData(color: onShell),
          unselectedIconTheme: IconThemeData(
            color: onShell.withValues(alpha: 0.75),
          ),
          selectedLabelTextStyle: label,
          unselectedLabelTextStyle: label,
        ),
        child: rail,
      ),
    );
  }
}
