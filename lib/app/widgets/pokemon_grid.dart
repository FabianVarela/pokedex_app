import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The Pokémon as a grid of cards, shared by every list of the app.
///
/// Each card shows whether it is a favorite and whether its detail is open
/// beside the list; [onPokemonTap] decides where a tap goes, so each screen
/// keeps its own routes.
class PokemonGrid extends StatelessWidget {
  const new({required this.pokemon, required this.onPokemonTap, super.key});

  final List<PokemonSummary> pokemon;
  final ValueChanged<PokemonSummary> onPokemonTap;

  @override
  Widget build(BuildContext context) {
    return PokemonSliverGrid(
      itemCount: pokemon.length,
      compact: context.isMobile,
      itemBuilder: (_, index) {
        return PokemonGridCard(
          pokemon: pokemon[index],
          onTap: () => onPokemonTap(pokemon[index]),
        );
      },
    );
  }
}

class PokemonGridCard extends StatelessWidget {
  const new({required this.pokemon, required this.onTap, super.key});

  final PokemonSummary pokemon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PokemonCard(
      key: ValueKey(pokemon.id),
      id: pokemon.id,
      name: pokemon.name,
      isFavorite: context.select<FavoritesCubit, bool>(
        (cubit) => cubit.state.isFavorite(pokemon.id),
      ),
      isSelected: ListDetailScope.isSelected(context, pokemon.id),
      onTap: onTap,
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
