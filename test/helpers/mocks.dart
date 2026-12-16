import 'package:bloc_test/bloc_test.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/audio/audio.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

class MockPokemonRepository extends Mock implements PokemonRepository;

class MockFavoritesRepository extends Mock implements FavoritesRepository;

class MockPokedexEntryRepository extends Mock implements PokedexEntryRepository;

class MockPokedexVoice extends Mock implements PokedexVoice;

class MockCryPlayer extends Mock implements CryPlayer;

class MockCacheManager extends Mock implements BaseCacheManager;

class MockDeviceInfoPlugin extends Mock implements DeviceInfoPlugin;

class MockAndroidDeviceInfo extends Mock implements AndroidDeviceInfo;

class MockPokemonListCubit extends MockCubit<PokemonListState>
    implements PokemonListCubit;

class MockSearchCubit extends MockCubit<SearchState> implements SearchCubit;

class MockFavoritesCubit extends MockCubit<FavoritesState>
    implements FavoritesCubit;

class MockThemeCubit extends MockCubit<ThemeMode> implements ThemeCubit;

class MockPokemonDetailCubit extends MockCubit<PokemonDetailState>
    implements PokemonDetailCubit;

class MockPokedexEntryCubit extends MockCubit<PokedexEntryState>
    implements PokedexEntryCubit;

class MockPokedexAudioCubit extends MockCubit<PokedexAudioState>
    implements PokedexAudioCubit;

class MockLanguageCubit extends MockCubit<AppLanguage> implements LanguageCubit;
