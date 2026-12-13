import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// Adds [pokemon] to the favorites, or removes it.
class FavoriteButton extends StatelessWidget {
  const new({required this.pokemon, required this.color, super.key});

  final PokemonSummary pokemon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select<FavoritesCubit, bool>(
      (cubit) => cubit.state.isFavorite(pokemon.id),
    );

    return IconButton(
      tooltip: isFavorite
          ? context.l10n.removeFavoriteTooltip
          : context.l10n.addFavoriteTooltip,
      isSelected: isFavorite,
      color: color,
      icon: const Icon(Icons.favorite_border),
      selectedIcon: const Icon(Icons.favorite),
      onPressed: () => context.read<FavoritesCubit>().toggle(pokemon),
    );
  }
}
