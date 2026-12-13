import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/home/view/home_layout_scope.dart';
import 'package:pokedex_app/features/home/view/select_pokemon_view.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/list_filter_cubit.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokedex_app_bar.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_list_content.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/search_results.dart';
import 'package:pokedex_app/features/search/search.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The page of the root route: the list on one pane, or the prompt to pick
/// a Pokémon when the list already sits beside it.
class PokemonListPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeLayoutScope.isTwoPaneOf(context)
        ? const SelectPokemonView()
        : const PokemonListView();
  }
}

/// The list with its header, filter and search. It lays out by its own
/// width, since beside the detail it is narrower than the window.
class PokemonListView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) => Scaffold(
        appBar: PokedexAppBar(
          isCompact: WindowClass.fromWidth(constraints.maxWidth) == .compact,
        ),
        body: const SafeArea(top: false, child: _PokemonListBody()),
      ),
    );
  }
}

class _PokemonListBody extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final isSearching = context.select<SearchCubit, bool>(
      (cubit) => cubit.state.status != SearchStatus.idle,
    );
    if (isSearching) return const SearchResults();

    return Column(
      children: <Widget>[
        const ListFilterBar(),
        Expanded(
          child: switch (context.watch<ListFilterCubit>().state) {
            .all => const PokemonListContent(),
            .favorites => const FavoritesContent(),
          },
        ),
      ],
    );
  }
}

/// Switches between every Pokémon and the favorites.
class ListFilterBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Padding(
      padding: .fromLTRB(spacing.md, spacing.sm, spacing.md, 0),
      child: SizedBox(
        width: double.infinity,
        child: SegmentedButton<ListFilter>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: .all,
              icon: const Icon(Icons.grid_view),
              label: Text(context.l10n.filterAll),
            ),
            ButtonSegment(
              value: .favorites,
              icon: const Icon(Icons.favorite),
              label: Text(context.l10n.filterFavorites),
            ),
          ],
          selected: {context.watch<ListFilterCubit>().state},
          onSelectionChanged: (selection) {
            context.read<ListFilterCubit>().select(selection.single);
          },
        ),
      ),
    );
  }
}
