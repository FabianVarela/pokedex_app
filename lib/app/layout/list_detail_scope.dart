import 'package:pokedex_app/app/view/list_detail_shell.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// How a [ListDetailShell] shows its list and detail, for the widgets below
/// it.
///
/// With two panes the list stays on the leading side and the detail of the
/// [selectedId] on the other; with one, each is a screen of its own.
class ListDetailScope extends InheritedWidget {
  const new({
    required this.isTwoPane,
    required super.child,
    this.selectedId,
    super.key,
  });

  final bool isTwoPane;

  /// The Pokémon whose detail is open, if any.
  final int? selectedId;

  /// The layout above [context], or one pane with nothing selected.
  static ListDetailScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ListDetailScope>();
  }

  /// Whether the card of [id] is the one shown beside the list.
  static bool isSelected(BuildContext context, int id) {
    final scope = maybeOf(context);
    return scope != null && scope.isTwoPane && scope.selectedId == id;
  }

  /// Whether the list and the detail are side by side.
  static bool isTwoPaneOf(BuildContext context) {
    return maybeOf(context)?.isTwoPane ?? false;
  }

  @override
  bool updateShouldNotify(ListDetailScope oldWidget) {
    return oldWidget.isTwoPane != isTwoPane ||
        oldWidget.selectedId != selectedId;
  }
}
