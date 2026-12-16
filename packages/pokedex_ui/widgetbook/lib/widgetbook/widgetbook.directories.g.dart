// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:widgetbook/widgetbook.dart' as _widgetbook;
import 'package:widgetbook_catalog/widgetbook/use_cases/inset_screen.dart'
    as _widgetbook_catalog_widgetbook_use_cases_inset_screen;
import 'package:widgetbook_catalog/widgetbook/use_cases/message_view.dart'
    as _widgetbook_catalog_widgetbook_use_cases_message_view;
import 'package:widgetbook_catalog/widgetbook/use_cases/pokeball_icon.dart'
    as _widgetbook_catalog_widgetbook_use_cases_pokeball_icon;
import 'package:widgetbook_catalog/widgetbook/use_cases/pokedex_hinge.dart'
    as _widgetbook_catalog_widgetbook_use_cases_pokedex_hinge;
import 'package:widgetbook_catalog/widgetbook/use_cases/pokedex_lens.dart'
    as _widgetbook_catalog_widgetbook_use_cases_pokedex_lens;
import 'package:widgetbook_catalog/widgetbook/use_cases/pokedex_lid.dart'
    as _widgetbook_catalog_widgetbook_use_cases_pokedex_lid;
import 'package:widgetbook_catalog/widgetbook/use_cases/pokedex_search_field.dart'
    as _widgetbook_catalog_widgetbook_use_cases_pokedex_search_field;
import 'package:widgetbook_catalog/widgetbook/use_cases/pokedex_shell.dart'
    as _widgetbook_catalog_widgetbook_use_cases_pokedex_shell;
import 'package:widgetbook_catalog/widgetbook/use_cases/pokemon_card.dart'
    as _widgetbook_catalog_widgetbook_use_cases_pokemon_card;
import 'package:widgetbook_catalog/widgetbook/use_cases/stat_bar.dart'
    as _widgetbook_catalog_widgetbook_use_cases_stat_bar;
import 'package:widgetbook_catalog/widgetbook/use_cases/status_lights.dart'
    as _widgetbook_catalog_widgetbook_use_cases_status_lights;
import 'package:widgetbook_catalog/widgetbook/use_cases/tokens.dart'
    as _widgetbook_catalog_widgetbook_use_cases_tokens;
import 'package:widgetbook_catalog/widgetbook/use_cases/type_chip.dart'
    as _widgetbook_catalog_widgetbook_use_cases_type_chip;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookCategory(
    name: 'Tokens',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'AppColors',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'colors',
            builder:
                _widgetbook_catalog_widgetbook_use_cases_tokens.colorTokens,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppTextStyles',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'typography',
            builder: _widgetbook_catalog_widgetbook_use_cases_tokens
                .typographyTokens,
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookFolder(
    name: 'widgets',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'InsetScreen',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder: _widgetbook_catalog_widgetbook_use_cases_inset_screen
                .insetScreen,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'MessageView',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'empty',
            builder: _widgetbook_catalog_widgetbook_use_cases_message_view
                .emptyMessage,
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'error',
            builder: _widgetbook_catalog_widgetbook_use_cases_message_view
                .errorMessage,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'PokeballIcon',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder: _widgetbook_catalog_widgetbook_use_cases_pokeball_icon
                .pokeballIcon,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'PokedexHinge',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder: _widgetbook_catalog_widgetbook_use_cases_pokedex_hinge
                .pokedexHinge,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'PokedexLens',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder: _widgetbook_catalog_widgetbook_use_cases_pokedex_lens
                .pokedexLens,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'PokedexLid',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder:
                _widgetbook_catalog_widgetbook_use_cases_pokedex_lid.pokedexLid,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'PokedexSearchField',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder:
                _widgetbook_catalog_widgetbook_use_cases_pokedex_search_field
                    .searchField,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'PokedexShell',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder: _widgetbook_catalog_widgetbook_use_cases_pokedex_shell
                .pokedexShell,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'PokemonCard',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder: _widgetbook_catalog_widgetbook_use_cases_pokemon_card
                .pokemonCard,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'PokemonCardSkeleton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'loading',
            builder: _widgetbook_catalog_widgetbook_use_cases_pokemon_card
                .pokemonCardSkeleton,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'StatBar',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder: _widgetbook_catalog_widgetbook_use_cases_stat_bar.statBar,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'StatusLights',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'default',
            builder: _widgetbook_catalog_widgetbook_use_cases_status_lights
                .statusLights,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'TypeChip',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'all types',
            builder:
                _widgetbook_catalog_widgetbook_use_cases_type_chip.allTypeChips,
          ),
        ],
      ),
    ],
  ),
];
