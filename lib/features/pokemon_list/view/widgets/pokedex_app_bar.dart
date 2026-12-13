import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/features/search/search.dart';
import 'package:pokedex_app/features/theme/theme.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The red header of the Pokédex: its name, the theme switch and the search.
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
        children: [
          PokeballIcon(size: 28, color: context.appColors.onBrand),
          SizedBox(width: spacing.sm),
          Text(context.l10n.appTitle),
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
      actions: const [ThemeToggleButton()],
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

/// Switches between the light and dark theme.
class ThemeToggleButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return IconButton(
      tooltip: context.l10n.themeToggleTooltip,
      icon: Icon(brightness == .dark ? Icons.light_mode : Icons.dark_mode),
      onPressed: () => context.read<ThemeCubit>().toggle(brightness),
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
