import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_grid.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The shape of the grid while the first page loads.
class PokemonGridSkeleton extends StatelessWidget {
  const new({super.key});

  static const _cards = 18;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.listLoadingLabel,
      child: CustomScrollView(
        physics: const NeverScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: .all(context.appSpacing.md),
            sliver: SliverGrid.builder(
              gridDelegate: pokemonGridDelegate(context),
              itemCount: _cards,
              itemBuilder: (_, _) => const PokemonCardSkeleton(),
            ),
          ),
        ],
      ),
    );
  }
}
