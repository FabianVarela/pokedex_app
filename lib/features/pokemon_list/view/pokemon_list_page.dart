import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokedex_app_bar.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/pokemon_list_content.dart';
import 'package:pokedex_app/features/pokemon_list/view/widgets/search_results.dart';
import 'package:pokedex_app/features/search/search.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The home of the Pokédex: the paginated list and the search.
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

class PokemonListView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final isSearching = context.select<SearchCubit, bool>(
      (cubit) => cubit.state.status != SearchStatus.idle,
    );

    return Scaffold(
      appBar: PokedexAppBar(isCompact: context.windowClass == .compact),
      body: SafeArea(
        top: false,
        child: isSearching ? const SearchResults() : const PokemonListContent(),
      ),
    );
  }
}
