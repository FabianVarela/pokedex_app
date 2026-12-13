import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_app/app/widgets/pane_media_query.dart';
import 'package:pokedex_app/app/widgets/select_pokemon_view.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The frame of a list and the detail of one of its Pokémon.
///
/// When the window fits two panes it keeps [list] on the leading side and
/// [child], the page of the current route, beside it; otherwise it shows
/// [child] alone and each route is a screen of its own. The list lays out
/// by the size of its pane.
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
    return ListDetailScope(
      isTwoPane: context.isLarge,
      selectedId: selectedId,
      child: context.isLarge
          ? Row(
              children: <Widget>[
                SizedBox(
                  width: context.isExtraLarge ? largeListWidth : listWidth,
                  child: PaneMediaQuery(child: list),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: child),
              ],
            )
          : child,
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
