import 'dart:ui' show DisplayFeature, DisplayFeatureState;

import 'package:duo_kit/duo_kit.dart';
import 'package:flutter/services.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_app/app/widgets/pane_media_query.dart';
import 'package:pokedex_app/app/widgets/select_pokemon_view.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The frame of a list and the detail of one of its Pokémon.
///
/// When the window fits two panes it keeps [list] on the leading side and
/// [child], the page of the current route, beside it; otherwise it shows
/// [child] alone and each route is a screen of its own. Each pane lays out
/// by its own size.
///
/// The two panes look like the screens of the Pokédex opened like a book:
/// each one in its frame on the red shell, with the hinge between them. On
/// a foldable each half of the device is a pane, open flat or half open,
/// and the real fold takes the place of the hinge: the list on the leading
/// half of a book, or the detail on top of a laptop and the list below.
class ListDetailShell extends StatelessWidget {
  const new({
    required this.list,
    required this.child,
    this.selectedId,
    super.key,
  });

  static const listWidth = 380.0;
  static const largeListWidth = 480.0;

  final Widget list;
  final Widget child;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    final isTwoPane = context.hasDetailPane;

    return ListDetailScope(
      isTwoPane: isTwoPane,
      selectedId: selectedId,
      child: isTwoPane ? _ListDetailPanes(list: list, detail: child) : child,
    );
  }
}

class _ListDetailPanes extends StatelessWidget {
  const new({required this.list, required this.detail});

  final Widget list;
  final Widget detail;

  @override
  Widget build(BuildContext context) {
    final listPane = InsetScreen(child: PaneMediaQuery(child: list));
    final detailPane = InsetScreen(child: PaneMediaQuery(child: detail));

    final listWidth = context.isExtraLarge
        ? ListDetailShell.largeListWidth
        : ListDetailShell.listWidth;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: .light,
      child: ColoredBox(
        color: context.appDevice.shell,
        child: SafeArea(
          child: Padding(
            padding: .all(context.appSpacing.xs),
            child: _FoldGap(
              isFoldable: context.isFoldable || context.hasSystemStrip,
              width: context.appSpacing.md,
              child: FoldSplitView(
                first: context.isTabletop ? detailPane : listPane,
                second: context.isTabletop ? listPane : detailPane,
                unfoldedBuilder: (_, first, second) {
                  final (list, detail) = context.isTabletop
                      ? (second, first)
                      : (first, second);

                  return Row(
                    crossAxisAlignment: .stretch,
                    children: <Widget>[
                      SizedBox(width: listWidth, child: list),
                      PokedexHinge(width: context.appSpacing.md),
                      Expanded(child: detail),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Keeps a gap of at least [width] between the panes at the fold, flat or
/// half open, so they do not move when the device folds.
///
/// iPhone Duo reports no fold while flat, and folds in the middle of its
/// window; an Android foldable may report a fold with no width. Either
/// becomes a fold [width] wide for the [FoldSplitView] below. A flat fold
/// across the window, as on a flip phone, is left as it is.
///
/// Whether the device [isFoldable] is decided above, where the [SafeArea]
/// has not taken the strip of iPhone Duo out of the padding.
class _FoldGap extends StatelessWidget {
  const new({
    required this.isFoldable,
    required this.width,
    required this.child,
  });

  final bool isFoldable;
  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!isFoldable) return child;

    final data = MediaQuery.of(context);
    final fold = data.displayFeatures
        .where((feature) => feature.type == .fold || feature.type == .hinge)
        .firstOrNull;

    final bounds =
        fold?.bounds ??
        Rect.fromLTWH(data.size.width / 2, 0, 0, data.size.height);
    final state = fold?.state ?? DisplayFeatureState.postureFlat;

    final isAcross = bounds.width > bounds.height;
    final isFlatAcross = isAcross && state != .postureHalfOpened;

    if (isFlatAcross || bounds.shortestSide >= width) return child;
    return MediaQuery(
      data: data.copyWith(
        displayFeatures: <DisplayFeature>[
          for (final feature in data.displayFeatures)
            if (feature != fold) feature,
          DisplayFeature(
            bounds: Rect.fromCenter(
              center: bounds.center,
              width: isAcross ? bounds.width : width,
              height: isAcross ? width : bounds.height,
            ),
            type: .fold,
            state: state,
          ),
        ],
      ),
      child: child,
    );
  }
}

/// The page of the root route of a [ListDetailShell]: the [list] on one
/// pane, or the prompt to pick a Pokémon when the list already sits beside.
class ListDetailHome extends StatelessWidget {
  const new({required this.list, super.key});

  final Widget list;

  @override
  Widget build(BuildContext context) {
    return ListDetailScope.isTwoPaneOf(context)
        ? const SelectPokemonView()
        : list;
  }
}
