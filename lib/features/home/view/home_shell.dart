import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/features/home/view/home_layout_scope.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_app/features/search/search.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The frame of the list and the detail routes.
///
/// It owns the cubits of the list, so the list keeps its pages, filter and
/// search while the user opens details or the window changes size. From the
/// expanded window class up it shows the list beside [child], the page of
/// the current route; below it shows [child] alone.
class HomeShell extends StatelessWidget {
  const new({required this.child, this.selectedId, super.key});

  final Widget child;
  final int? selectedId;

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
        BlocProvider(create: (_) => ListFilterCubit()),
      ],
      child: HomeLayout(selectedId: selectedId, child: child),
    );
  }
}

class HomeLayout extends StatelessWidget {
  const new({required this.child, this.selectedId, super.key});

  final Widget child;
  final int? selectedId;

  @override
  Widget build(BuildContext context) {
    return HomeLayoutScope(
      isTwoPane: context.windowClass.fitsTwoPanes,
      selectedId: selectedId,
      child: context.windowClass.fitsTwoPanes
          ? Row(
              children: <Widget>[
                SizedBox(
                  width: context.windowClass == .large ? 480 : 380,
                  child: const PokemonListView(),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: child),
              ],
            )
          : child,
    );
  }
}
