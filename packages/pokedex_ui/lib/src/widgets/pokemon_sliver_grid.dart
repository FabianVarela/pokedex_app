import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';

/// The grid of Pokémon cards, as a sliver: as many columns as fit, narrower
/// cards when [compact], and only the visible cards built.
///
/// It knows nothing about the Pokémon: [itemBuilder] builds each card, so
/// the list, the search, the favorites and the loading skeleton share it.
class PokemonSliverGrid extends StatelessWidget {
  const new({
    required this.itemCount,
    required this.itemBuilder,
    this.compact = false,
    super.key,
  });

  /// How wide a card can be, in a compact space and otherwise.
  static const compactCardExtent = 136.0;
  static const cardExtent = 168.0;

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  /// Whether the grid lays out in a narrow space, such as a phone or a pane
  /// beside the detail. The app decides it from its breakpoints.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return SliverPadding(
      padding: .all(spacing.md),
      sliver: SliverGrid.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: compact ? compactCardExtent : cardExtent,
          childAspectRatio: 0.82,
          mainAxisSpacing: spacing.sm,
          crossAxisSpacing: spacing.sm,
        ),
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      ),
    );
  }
}
