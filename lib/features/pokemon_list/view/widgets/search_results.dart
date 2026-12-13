import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/extensions/extensions.dart';
import 'package:pokedex_app/app/router/app_routes.dart';
import 'package:pokedex_app/app/widgets/pokemon_grid.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/search_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The Pokémon stored on the device that match the search.
class SearchResults extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SearchCubit>().state;

    return switch (state.status) {
      .loading when state.results.isEmpty => const Center(
        child: CircularProgressIndicator(),
      ),
      .failure => MessageView(
        title: context.l10n.searchFailureTitle,
        message: state.failure?.message(context.l10n),
      ),
      .success when state.results.isEmpty => MessageView(
        title: context.l10n.searchEmptyTitle(state.query),
        message: context.l10n.searchEmptyMessage,
        illustration: Icon(
          Icons.search_off,
          size: 72,
          color: context.appColors.textSecondary,
        ),
      ),
      _ => CustomScrollView(
        slivers: <Widget>[
          PokemonGrid(
            pokemon: state.results,
            onPokemonTap: (pokemon) {
              context.go(AppRoutes.pokemon(pokemon.id));
            },
          ),
        ],
      ),
    };
  }
}
