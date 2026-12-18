import 'package:duo_kit/duo_kit.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_app/app/widgets/navigation_bars.dart';
import 'package:pokedex_app/app/widgets/pane_media_query.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The tabs on iPhone Duo, with the rail in the strip of the system, and on
/// the cover display of any foldable.
///
/// On the cover display, with the device closed, the screen sits in its
/// frame on the red shell, and a switch beside the tabs closes the lid of
/// the Pokédex over it; tapping the lid or a tab opens it again, and so does
/// opening the device. The tabs keep their state when the frame comes and
/// goes, since go_router keys their shell.
class FoldShell extends StatefulWidget {
  const new({required this.navigationShell, super.key});

  /// The height below which the rail in the strip of the system shows only
  /// its icons, as the camera and the status take part of it.
  static const _railLabelsHeight = 600.0;

  final StatefulNavigationShell navigationShell;

  @override
  State<FoldShell> createState() => _FoldShellState();
}

class _FoldShellState extends State<FoldShell> {
  var _isClosed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!context.isCover) _isClosed = false;
  }

  @override
  Widget build(BuildContext context) {
    final page = widget.navigationShell;
    final closeSwitch = context.isCover
        ? _CloseSwitch(isClosed: _isClosed, onChanged: _setClosed)
        : null;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: .light,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: FoldScaffold(
          body: Stack(
            fit: .expand,
            children: <Widget>[
              ExcludeSemantics(
                excluding: _isClosed,
                child: context.isCover ? _CoverScreen(child: page) : page,
              ),
              AnimatedSwitcher(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : MotionTokens.medium,
                child: _isClosed
                    ? _Lid(onOpen: () => _setClosed(false))
                    : const SizedBox.shrink(),
              ),
            ],
          ),
          navigationBuilder: (context, placement) => switch (placement) {
            .bottom => AppBottomBar(
              selectedIndex: widget.navigationShell.currentIndex,
              onSelected: _goToTab,
              isOnShell: context.isCover,
              trailing: closeSwitch,
            ),
            .left || .right => AppRail(
              selectedIndex: widget.navigationShell.currentIndex,
              onSelected: _goToTab,
              hasLabels:
                  MediaQuery.sizeOf(context).height >=
                  FoldShell._railLabelsHeight,
              isOnShell: true,
              trailing: closeSwitch,
            ),
          },
        ),
      ),
    );
  }

  void _goToTab(int index) {
    _setClosed(false);
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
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
      child: GestureDetector(
        onTap: onOpen,
        child: ColoredBox(
          color: context.appDevice.shell,
          child: const SafeArea(bottom: false, child: PokedexLid()),
        ),
      ),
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
          Switch(value: isClosed, onChanged: onChanged),
          Text(
            context.l10n.closePokedexSwitch,
            style: TextTheme.of(context).labelMedium
                ?.copyWith(color: context.appDevice.onShell),
          ),
        ],
      ),
    );
  }
}
