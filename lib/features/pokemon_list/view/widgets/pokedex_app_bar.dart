import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/app/widgets/language_menu_button.dart';
import 'package:pokedex_app/app/widgets/refresh_button.dart';
import 'package:pokedex_app/app/widgets/theme_toggle_button.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/features/pokemon_list/cubit/search_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The red header of the Pokédex: its lens and lights, its name, the
/// search, the language and theme switches, and a refresh button on the web
/// and desktop.
///
/// On compact windows the search goes below the title; from the medium
/// class up it sits beside it.
class PokedexAppBar extends StatelessWidget implements PreferredSizeWidget {
  const new({required this.isCompact, super.key});

  static const _searchHeight = 64.0;
  static const _searchMaxWidth = 480.0;

  final bool isCompact;

  @override
  Size get preferredSize {
    return Size.fromHeight(kToolbarHeight + (isCompact ? _searchHeight : 0));
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return AppBar(
      titleSpacing: spacing.md,
      title: Row(
        children: <Widget>[
          const _DeviceStatus(),
          SizedBox(width: spacing.sm),
          Flexible(
            child: FittedBox(
              fit: .scaleDown,
              alignment: .centerStart,
              child: Text(context.l10n.appTitle),
            ),
          ),
          if (!isCompact) ...[
            SizedBox(width: spacing.lg),
            Flexible(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _searchMaxWidth),
                child: const PokemonSearchBar(),
              ),
            ),
          ],
        ],
      ),
      actions: <Widget>[
        RefreshButton(onRefresh: context.read<PokemonListCubit>().refresh),
        const LanguageMenuButton(),
        const ThemeToggleButton(),
      ],
      bottom: isCompact
          ? PreferredSize(
              preferredSize: const Size.fromHeight(_searchHeight),
              child: Padding(
                padding: .fromLTRB(spacing.md, 0, spacing.md, spacing.sm),
                child: const PokemonSearchBar(),
              ),
            )
          : null,
    );
  }
}

/// The lens of the Pokédex and its lights, which tell how the list loads:
/// yellow while it loads, red when it failed or shows stored data, and
/// green once it is up to date.
class _DeviceStatus extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final lit = context.select<PokemonListCubit, PokedexLight?>(
      (cubit) => switch (cubit.state) {
        PokemonListState(status: .loading) ||
        PokemonListState(isLoadingMore: true) => .yellow,
        PokemonListState(status: .failure) ||
        PokemonListState(isShowingStoredData: true) => .red,
        PokemonListState(status: .success) => .green,
        _ => null,
      },
    );

    return Row(
      mainAxisSize: .min,
      crossAxisAlignment: .start,
      spacing: context.appSpacing.xs,
      children: <Widget>[
        const PokedexLens(size: 36),
        StatusLights(lit: lit, size: 8),
      ],
    );
  }
}

/// The search field, wired to the [SearchCubit].
class PokemonSearchBar extends StatefulWidget {
  const new({super.key});

  @override
  State<PokemonSearchBar> createState() => _PokemonSearchBarState();
}

class _PokemonSearchBarState extends State<PokemonSearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PokedexSearchField(
      controller: _controller,
      hintText: context.l10n.searchHint,
      clearTooltip: context.l10n.searchClearTooltip,
      onChanged: context.read<SearchCubit>().search,
    );
  }
}
