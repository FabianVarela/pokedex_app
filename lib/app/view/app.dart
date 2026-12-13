import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/dependencies/app_dependencies.dart';
import 'package:pokedex_app/app/router/app_router.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppDependencies(child: AppView());
  }
}

/// Creates the app wide cubits from the repositories above it.
class AppView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LanguageCubit()),
        BlocProvider(
          create: (context) {
            return FavoritesCubit(
              repository: context.read<FavoritesRepository>(),
            )..watch();
          },
        ),
      ],
      child: const _PokedexMaterialApp(),
    );
  }
}

class _PokedexMaterialApp extends StatefulWidget {
  const new();

  @override
  State<_PokedexMaterialApp> createState() => _PokedexMaterialAppState();
}

class _PokedexMaterialAppState extends State<_PokedexMaterialApp> {
  final GoRouter _router = AppRouter.create();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: context.watch<ThemeCubit>().state,
      locale: context.watch<LanguageCubit>().state.locale,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: _router,
    );
  }
}
