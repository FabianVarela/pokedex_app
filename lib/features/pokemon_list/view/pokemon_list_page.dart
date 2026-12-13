import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/search_cubit.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokedex_app_bar.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_list_content.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/search_results.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The Pokédex tab: creates the cubits of the list and its search, and
/// starts loading the first page.
class PokemonListPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final cubit = PokemonListCubit(
              repository: context.read<PokemonRepository>(),
            );

            unawaited(cubit.load());
            return cubit;
          },
        ),
        BlocProvider(
          create: (context) {
            return SearchCubit(repository: context.read<PokemonRepository>());
          },
        ),
      ],
      child: const PokemonListView(),
    );
  }
}

/// The list with its header and search. Beside the detail it lays out by
/// the size of its pane, which is narrower than the window.
class PokemonListView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PokedexAppBar(isCompact: context.isMobile),
      body: const SafeArea(top: false, child: _PokemonListBody()),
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

    return const PokemonListContent();
  }
}
