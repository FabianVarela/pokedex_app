import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokedex_entry_section.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokemon_detail_content.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../helpers/helpers.dart';

void main() {
  late MockPokemonDetailCubit detailCubit;
  late MockPokedexEntryCubit entryCubit;
  late MockPokedexAudioCubit audioCubit;

  Future<void> pumpView(
    WidgetTester tester,
    PokemonDetailState state, {
    PokedexEntryState entryState = const PokedexEntryState(),
    Stream<PokedexAudioState> audioStates = const Stream.empty(),
    TestDependencies? dependencies,
    bool isTwoPane = false,
  }) {
    whenListen(
      detailCubit,
      const Stream<PokemonDetailState>.empty(),
      initialState: state,
    );
    whenListen(
      entryCubit,
      const Stream<PokedexEntryState>.empty(),
      initialState: entryState,
    );
    whenListen(
      audioCubit,
      audioStates,
      initialState: const PokedexAudioState(),
    );
    return tester.pumpApp(
      ListDetailScope(
        isTwoPane: isTwoPane,
        child: MultiBlocProvider(
          providers: [
            BlocProvider<PokemonDetailCubit>.value(value: detailCubit),
            BlocProvider<PokedexEntryCubit>.value(value: entryCubit),
            BlocProvider<PokedexAudioCubit>.value(value: audioCubit),
          ],
          child: const PokemonDetailView(id: 25),
        ),
      ),
      dependencies: dependencies,
    );
  }

  Widget inLanguage(String languageCode, Widget child) {
    return Builder(
      builder: (context) => Localizations.override(
        context: context,
        locale: Locale(languageCode),
        child: child,
      ),
    );
  }

  setUp(() {
    detailCubit = MockPokemonDetailCubit();
    entryCubit = MockPokedexEntryCubit();
    audioCubit = MockPokedexAudioCubit();
    when(() => detailCubit.load()).thenAnswer((_) async {});
  });

  group('PokemonDetailPage', () {
    testWidgets('loads the detail of its Pokémon', (tester) async {
      // Arrange
      final repository = MockPokemonRepository();
      when(() => repository.getDetail(id: 25))
          .thenAnswer((_) => Stream.value(Right(detail(25))));

      // Act
      await tester.pumpApp(
        const PokemonDetailPage(id: 25),
        dependencies: TestDependencies(pokemonRepository: repository),
      );
      await tester.pump();

      // Assert
      expect(find.byType(PokemonDetailContent), findsOneWidget);
      verify(() => repository.getDetail(id: 25)).called(1);
    });

    testWidgets('shows the entry in the language of the app', (tester) async {
      // Arrange
      final repository = MockPokemonRepository();
      final entries = MockPokedexEntryRepository();
      when(() => repository.getDetail(id: 25))
          .thenAnswer((_) => Stream.value(Right(detail(25))));
      when(() => entries.getEntry(id: 25, languageCode: 'en'))
          .thenAnswer((_) => Stream.value(Right(entry())));

      // Act
      await tester.pumpApp(
        const PokemonDetailPage(id: 25),
        dependencies: TestDependencies(
          pokemonRepository: repository,
          pokedexEntryRepository: entries,
        ),
      );
      await tester.pump();

      // Assert
      expect(find.byType(PokedexEntrySection), findsOneWidget);
    });

    testWidgets('loads the entry again when the language changes', (
      tester,
    ) async {
      // Arrange
      final entries = MockPokedexEntryRepository();
      when(
        () =>
            entries.getEntry(id: 25, languageCode: any(named: 'languageCode')),
      ).thenAnswer((_) => const Stream.empty());
      final dependencies = TestDependencies(pokedexEntryRepository: entries);
      when(() => dependencies.pokemonRepository.getDetail(id: 25))
          .thenAnswer((_) => const Stream.empty());
      await tester.pumpApp(
        inLanguage('en', const PokemonDetailPage(id: 25)),
        dependencies: dependencies,
      );

      // Act
      await tester.pumpApp(
        inLanguage('es', const PokemonDetailPage(id: 25)),
        dependencies: dependencies,
      );

      // Assert
      verifyInOrder([
        () => entries.getEntry(id: 25, languageCode: 'en'),
        () => entries.getEntry(id: 25, languageCode: 'es'),
      ]);
    });
  });

  group('PokemonDetailView', () {
    testWidgets('shows a spinner titled with the number while loading', (
      tester,
    ) async {
      // Act
      await pumpView(tester, const PokemonDetailState(status: .loading));

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('#025'), findsOneWidget);
    });

    testWidgets('explains the failure and retries', (tester) async {
      // Arrange
      await pumpView(
        tester,
        const PokemonDetailState(status: .failure, failure: NotFoundFailure()),
      );

      // Act
      await tester.tap(find.text('Retry'));

      // Assert
      expect(find.text('This Pokémon could not be loaded'), findsOneWidget);
      verify(() => detailCubit.load()).called(1);
    });

    testWidgets('hides the back button beside the list', (tester) async {
      // Act
      await pumpView(
        tester,
        const PokemonDetailState(status: .loading),
        isTwoPane: true,
      );

      // Assert
      expect(
        tester.widget<AppBar>(find.byType(AppBar)).automaticallyImplyLeading,
        isFalse,
      );
    });

    testWidgets('shows the loaded detail with its entry', (tester) async {
      // Act
      await pumpView(
        tester,
        PokemonDetailState(status: .success, detail: detail(25)),
        entryState: PokedexEntryState(
          status: .success,
          languageCode: 'es',
          entry: entry(),
        ),
      );

      // Assert
      expect(
        tester
            .widget<PokemonDetailContent>(find.byType(PokemonDetailContent))
            .entry,
        entry(),
      );
    });

    testWidgets('refreshes the detail and retries the entry', (tester) async {
      // Arrange
      when(() => detailCubit.refresh()).thenAnswer((_) async {});
      when(() => entryCubit.retry()).thenAnswer((_) async {});
      await pumpView(
        tester,
        PokemonDetailState(status: .success, detail: detail(25)),
      );

      // Act
      await tester
          .widget<PokemonDetailContent>(find.byType(PokemonDetailContent))
          .onRefresh();

      // Assert
      verify(() => detailCubit.refresh()).called(1);
      verify(() => entryCubit.retry()).called(1);
    });

    testWidgets('tells when the cry could not be played', (tester) async {
      // Arrange
      final states = StreamController<PokedexAudioState>();
      addTearDown(states.close);
      await pumpView(
        tester,
        PokemonDetailState(status: .success, detail: detail(25)),
        audioStates: states.stream,
      );

      // Act
      states.add(const PokedexAudioState(failure: .cry));
      await tester.pump();

      // Assert
      expect(find.text('The cry could not be played.'), findsOneWidget);
    });

    testWidgets('tells when the device has no voice for the language', (
      tester,
    ) async {
      // Arrange
      final states = StreamController<PokedexAudioState>();
      addTearDown(states.close);
      await pumpView(
        tester,
        PokemonDetailState(status: .success, detail: detail(25)),
        audioStates: states.stream,
      );

      // Act
      states.add(const PokedexAudioState(failure: .voice));
      await tester.pump();

      // Assert
      expect(
        find.text('This device has no voice for this language.'),
        findsOneWidget,
      );
    });

    testWidgets('tells when a favorite could not be saved', (tester) async {
      // Arrange
      final favorites = MockFavoritesCubit();
      final changes = StreamController<FavoritesState>();
      addTearDown(changes.close);
      whenListen(
        favorites,
        changes.stream,
        initialState: const FavoritesState(status: .success),
      );
      await pumpView(
        tester,
        PokemonDetailState(status: .success, detail: detail(25)),
        dependencies: TestDependencies(favoritesCubit: favorites),
      );

      // Act
      changes
        ..add(const FavoritesState(status: .success))
        ..add(
          const FavoritesState(status: .success, toggleFailure: CacheFailure()),
        );
      await tester.pump();

      // Assert
      expect(find.text('The favorite could not be saved.'), findsOneWidget);
    });
  });
}
