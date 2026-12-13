import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/core/extensions/extensions.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/home/view/home_layout_scope.dart';
import 'package:pokedex_app/features/pokemon_detail/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokemon_detail_content.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The detail of the Pokémon [id], which opens from the list or a link.
class PokemonDetailPage extends StatelessWidget {
  const new({required this.id, super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = PokemonDetailCubit(
          repository: context.read<PokemonRepository>(),
          id: id,
        );

        unawaited(cubit.load());
        return cubit;
      },
      child: PokemonDetailView(id: id),
    );
  }
}

class PokemonDetailView extends StatelessWidget {
  const new({required this.id, super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PokemonDetailCubit>().state;

    return BlocListener<FavoritesCubit, FavoritesState>(
      listenWhen: (_, current) => current.toggleFailure != null,
      listener: _onFavoritesChanged,
      child: state.detail == null
          ? PokemonLoadingOrFailure(id: id, state: state)
          : PokemonDetailContent(
              detail: state.detail!,
              isShowingStoredData: state.isShowingStoredData,
              onRefresh: context.read<PokemonDetailCubit>().refresh,
            ),
    );
  }

  void _onFavoritesChanged(BuildContext context, FavoritesState _) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(context.l10n.favoriteFailure)));
  }
}

/// The detail while it loads or after it failed, titled with the number.
class PokemonLoadingOrFailure extends StatelessWidget {
  const new({required this.id, required this.state, super.key});

  final int id;
  final PokemonDetailState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !HomeLayoutScope.isTwoPaneOf(context),
        title: Text(PokedexFormat.number(id)),
      ),
      body: switch (state.status) {
        .failure => MessageView(
          title: context.l10n.detailFailureTitle,
          message: state.failure?.message(context.l10n),
          actionLabel: context.l10n.retryButton,
          onAction: context.read<PokemonDetailCubit>().load,
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
