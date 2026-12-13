import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/extensions/extensions.dart';
import 'package:pokedex_app/app/router/app_routes.dart';
import 'package:pokedex_app/app/widgets/offline_banner.dart';
import 'package:pokedex_app/app/widgets/pokemon_grid.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/load_more_footer.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_grid_skeleton.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The list in each of its states: loading, failed, empty and loaded.
class PokemonListContent extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PokemonListCubit>().state;

    return switch (state.status) {
      .initial || .loading => const PokemonGridSkeleton(),
      .failure => MessageView(
        title: context.l10n.listFailureTitle,
        message: state.failure?.message(context.l10n),
        actionLabel: context.l10n.retryButton,
        onAction: context.read<PokemonListCubit>().load,
      ),
      .success when state.items.isEmpty => MessageView(
        title: context.l10n.listEmptyTitle,
        actionLabel: context.l10n.retryButton,
        onAction: context.read<PokemonListCubit>().refresh,
      ),
      .success => PokemonListScroll(state: state),
    };
  }
}

/// The loaded list, which asks for the next page as its end comes near.
class PokemonListScroll extends StatelessWidget {
  const new({required this.state, super.key});

  /// How close to the end, in pixels, the next page starts loading.
  static const loadMoreThreshold = 600.0;

  final PokemonListState state;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (notification) {
        return _onScrollMetrics(context, notification.metrics);
      },
      child: NotificationListener<ScrollUpdateNotification>(
        onNotification: (notification) {
          return _onScrollMetrics(context, notification.metrics);
        },
        child: RefreshIndicator(
          onRefresh: context.read<PokemonListCubit>().refresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: <Widget>[
              if (state.isShowingStoredData)
                const SliverToBoxAdapter(child: OfflineBanner()),
              PokemonGrid(
                pokemon: state.items,
                onPokemonTap: (pokemon) {
                  context.go(AppRoutes.pokemon(pokemon.id));
                },
              ),
              SliverToBoxAdapter(
                child: LoadMoreFooter(
                  isLoading: state.isLoadingMore,
                  failure: state.loadMoreFailure,
                  onRetry: context.read<PokemonListCubit>().loadMore,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _onScrollMetrics(BuildContext context, ScrollMetrics metrics) {
    if (metrics.extentAfter < loadMoreThreshold) {
      unawaited(context.read<PokemonListCubit>().loadMore());
    }
    return false;
  }
}
