import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/router/app_routes.dart';
import 'package:pokedex_app/app/widgets/pokemon_grid.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The favorite Pokémon, which are stored on the device and show offline.
class FavoritesContent extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<FavoritesCubit>().state;

    return switch (state.status) {
      .loading => const Center(child: CircularProgressIndicator()),
      .failure when state.favorites.isEmpty => MessageView(
        title: context.l10n.favoritesFailureTitle,
        message: context.l10n.cacheFailureMessage,
      ),
      _ when state.favorites.isEmpty => MessageView(
        title: context.l10n.favoritesEmptyTitle,
        message: context.l10n.favoritesEmptyMessage,
        illustration: Icon(
          Icons.favorite_border,
          size: 72,
          color: context.appColors.textSecondary,
        ),
      ),
      _ => CustomScrollView(
        slivers: <Widget>[
          PokemonGrid(
            pokemon: state.favorites,
            onPokemonTap: (pokemon) {
              context.go(AppRoutes.favorite(pokemon.id));
            },
          ),
        ],
      ),
    };
  }
}
