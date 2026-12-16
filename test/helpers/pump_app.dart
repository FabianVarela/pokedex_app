import 'package:bloc_test/bloc_test.dart';
import 'package:duo_kit/duo_kit.dart';
import 'package:duo_kit/testing.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/audio/audio.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import 'mocks.dart';

/// What the app puts above every screen, replaced by mocks unless a test
/// passes its own.
class TestDependencies {
  new({
    PokemonRepository? pokemonRepository,
    PokedexEntryRepository? pokedexEntryRepository,
    PokedexVoice? voice,
    CryPlayer? cryPlayer,
    BaseCacheManager? cacheManager,
    FavoritesCubit? favoritesCubit,
    ThemeCubit? themeCubit,
    LanguageCubit? languageCubit,
  }) : pokemonRepository = pokemonRepository ?? MockPokemonRepository(),
       pokedexEntryRepository =
           pokedexEntryRepository ?? _emptyEntryRepository(),
       voice = voice ?? _silentVoice(),
       cryPlayer = cryPlayer ?? _silentCryPlayer(),
       cacheManager = cacheManager ?? _emptyCacheManager(),
       favoritesCubit = favoritesCubit ?? _idleFavoritesCubit(),
       themeCubit = themeCubit ?? _systemThemeCubit(),
       languageCubit = languageCubit ?? _systemLanguageCubit();

  final PokemonRepository pokemonRepository;
  final PokedexEntryRepository pokedexEntryRepository;
  final PokedexVoice voice;
  final CryPlayer cryPlayer;
  final BaseCacheManager cacheManager;
  final FavoritesCubit favoritesCubit;
  final ThemeCubit themeCubit;
  final LanguageCubit languageCubit;

  Widget wrap(Widget child) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: pokemonRepository),
        RepositoryProvider.value(value: pokedexEntryRepository),
        RepositoryProvider.value(value: voice),
        RepositoryProvider.value(value: cryPlayer),
        RepositoryProvider.value(value: cacheManager),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: favoritesCubit),
          BlocProvider.value(value: themeCubit),
          BlocProvider.value(value: languageCubit),
        ],
        child: child,
      ),
    );
  }

  static PokedexEntryRepository _emptyEntryRepository() {
    final repository = MockPokedexEntryRepository();
    when(
      () => repository.getEntry(
        id: any(named: 'id'),
        languageCode: any(named: 'languageCode'),
      ),
    ).thenAnswer((_) => const Stream.empty());
    return repository;
  }

  static PokedexVoice _silentVoice() {
    final voice = MockPokedexVoice();
    when(voice.stop).thenAnswer((_) async {});
    return voice;
  }

  static CryPlayer _silentCryPlayer() {
    final cryPlayer = MockCryPlayer();
    when(cryPlayer.stop).thenAnswer((_) async {});
    return cryPlayer;
  }

  static BaseCacheManager _emptyCacheManager() {
    final cacheManager = MockCacheManager();
    when(
      () => cacheManager.getFileStream(
        any(),
        key: any(named: 'key'),
        headers: any(named: 'headers'),
        withProgress: any(named: 'withProgress'),
      ),
    ).thenAnswer((_) => const Stream.empty());
    return cacheManager;
  }

  static FavoritesCubit _idleFavoritesCubit() {
    final cubit = MockFavoritesCubit();
    whenListen(
      cubit,
      const Stream<FavoritesState>.empty(),
      initialState: const FavoritesState(status: .success),
    );
    return cubit;
  }

  static LanguageCubit _systemLanguageCubit() {
    final cubit = MockLanguageCubit();
    whenListen(
      cubit,
      const Stream<AppLanguage>.empty(),
      initialState: AppLanguage.system,
    );
    return cubit;
  }

  static ThemeCubit _systemThemeCubit() {
    final cubit = MockThemeCubit();
    whenListen(
      cubit,
      const Stream<ThemeMode>.empty(),
      initialState: ThemeMode.system,
    );
    return cubit;
  }
}

extension PumpApp on WidgetTester {
  /// Pumps [widget] as the home of the app, with its theme, translations
  /// and [dependencies], in a window [size] wide, or in the window of a
  /// foldable [pose].
  Future<void> pumpApp(
    Widget widget, {
    TestDependencies? dependencies,
    Size size = const Size(400, 800),
    FoldTestPose? pose,
  }) {
    _setWindow(size, pose);
    return pumpWidget(
      (dependencies ?? TestDependencies()).wrap(
        MaterialApp(
          theme: AppTheme.light,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: widget,
        ),
      ),
    );
  }

  /// Pumps the app with [router], to test navigation, with the
  /// [verticalBarEdge] a fold bridge would report, on a device that
  /// [hasHinge] or not.
  Future<void> pumpRouterApp(
    GoRouter router, {
    TestDependencies? dependencies,
    Size size = const Size(400, 800),
    FoldTestPose? pose,
    FoldVerticalBarEdge verticalBarEdge = .unspecified,
    bool hasHinge = false,
    ThemeData? theme,
  }) {
    _setWindow(size, pose);
    return pumpWidget(
      FoldableDevice(
        hasHinge: hasHinge,
        child: FoldBridgeScope(
          verticalBarEdge: verticalBarEdge,
          child: (dependencies ?? TestDependencies()).wrap(
            MaterialApp.router(
              theme: theme ?? AppTheme.light,
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: const Locale('en'),
              routerConfig: router,
            ),
          ),
        ),
      ),
    );
  }

  void _setWindow(Size size, FoldTestPose? pose) {
    view
      ..physicalSize = pose?.data.size ?? size
      ..devicePixelRatio = 1;
    if (pose != null) {
      view
        ..padding = _toViewPadding(pose.data.padding)
        ..viewPadding = _toViewPadding(pose.data.viewPadding)
        ..displayFeatures = pose.data.displayFeatures;
    }
    addTearDown(view.reset);
  }

  FakeViewPadding _toViewPadding(EdgeInsets insets) {
    return FakeViewPadding(
      left: insets.left,
      top: insets.top,
      right: insets.right,
      bottom: insets.bottom,
    );
  }
}
