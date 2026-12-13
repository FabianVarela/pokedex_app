import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/router/app_router.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/home/view/home_layout_scope.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The columns of the Pokémon grid: as many as fit, wider cards from the
/// medium window class up.
SliverGridDelegate pokemonGridDelegate(BuildContext context) {
  final spacing = context.appSpacing;
  final isCompact = context.windowClass == WindowClass.compact;
  return SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: isCompact ? 136 : 168,
    childAspectRatio: 0.82,
    mainAxisSpacing: spacing.sm,
    crossAxisSpacing: spacing.sm,
  );
}

/// The Pokémon as a grid of cards, built lazily: only the visible cards load
/// their image.
class PokemonGrid extends StatelessWidget {
  const new({required this.pokemon, super.key});

  final List<PokemonSummary> pokemon;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: .all(context.appSpacing.md),
      sliver: SliverGrid.builder(
        gridDelegate: pokemonGridDelegate(context),
        itemCount: pokemon.length,
        itemBuilder: (_, index) => PokemonGridCard(pokemon: pokemon[index]),
      ),
    );
  }
}

class PokemonGridCard extends StatelessWidget {
  const new({required this.pokemon, super.key});

  final PokemonSummary pokemon;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select<FavoritesCubit, bool>(
      (cubit) => cubit.state.isFavorite(pokemon.id),
    );

    return PokemonCard(
      key: ValueKey(pokemon.id),
      id: pokemon.id,
      name: pokemon.name,
      isFavorite: isFavorite,
      isSelected: HomeLayoutScope.isSelected(context, pokemon.id),
      onTap: () => context.go(AppRouter.pokemon(pokemon.id)),
      image: SizedBox.expand(
        child: PokemonImage(
          url: pokemon.imageUrl,
          pixelated: true,
          cacheManager: context.read<BaseCacheManager>(),
        ),
      ),
    );
  }
}
