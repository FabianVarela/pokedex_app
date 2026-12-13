import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_app/features/search/search.dart';
import 'package:pokedex_app/features/theme/theme.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

class MockPokemonRepository extends Mock implements PokemonRepository;

class MockFavoritesRepository extends Mock implements FavoritesRepository;

class MockCacheManager extends Mock implements BaseCacheManager;

class MockPokemonListCubit extends MockCubit<PokemonListState>
    implements PokemonListCubit;

class MockSearchCubit extends MockCubit<SearchState> implements SearchCubit;

class MockFavoritesCubit extends MockCubit<FavoritesState>
    implements FavoritesCubit;

class MockThemeCubit extends MockCubit<ThemeMode> implements ThemeCubit;
