import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/widgets/offline_banner.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/cry_button.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/favorite_button.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokemon_detail_content.dart';
import 'package:pokedex_app/features/pokemon_detail/view/widgets/pokemon_info_card.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../../../helpers/helpers.dart';

void main() {
  Future<void> pumpContent(
    WidgetTester tester, {
    PokemonDetail? pokemon,
    PokedexEntry? pokedexEntry,
    bool isShowingStoredData = false,
    bool isTwoPane = false,
    Size size = const Size(400, 900),
    RefreshCallback? onRefresh,
    PokedexAudioState audioState = const PokedexAudioState(),
  }) {
    final audio = MockPokedexAudioCubit();
    whenListen(
      audio,
      const Stream<PokedexAudioState>.empty(),
      initialState: audioState,
    );
    return tester.pumpApp(
      BlocProvider<PokedexAudioCubit>.value(
        value: audio,
        child: ListDetailScope(
          isTwoPane: isTwoPane,
          child: PokemonDetailContent(
            detail: pokemon ?? detail(25),
            entry: pokedexEntry,
            isShowingStoredData: isShowingStoredData,
            onRefresh: onRefresh ?? () async {},
          ),
        ),
      ),
      size: size,
    );
  }

  group('PokemonDetailContent', () {
    testWidgets('keeps the lens off while it is silent', (tester) async {
      // Act
      await pumpContent(tester);

      // Assert
      final lens = tester.widget<PokedexLens>(find.byType(PokedexLens));
      expect(lens.isActive, isFalse);
    });

    for (final audio in PokedexAudio.values) {
      testWidgets('lights the lens while it plays the ${audio.name}', (
        tester,
      ) async {
        // Act
        await pumpContent(
          tester,
          audioState: PokedexAudioState(playing: audio),
        );

        // Assert
        final lens = tester.widget<PokedexLens>(find.byType(PokedexLens));
        expect(lens.isActive, isTrue);
      });
    }

    testWidgets('titles the detail with the name and the number', (
      tester,
    ) async {
      // Act
      await pumpContent(tester);

      // Assert
      expect(find.text('Pokemon 25'), findsOneWidget);
      expect(find.text('#025'), findsOneWidget);
      expect(find.byType(FavoriteButton), findsOneWidget);
      expect(find.byType(CryButton), findsNothing);
    });

    testWidgets('offers the cry when the Pokémon has one', (tester) async {
      // Act
      await pumpContent(
        tester,
        pokemon: detail(25, cryUrl: 'https://cries.test/25.ogg'),
      );

      // Assert
      expect(
        tester.widget<CryButton>(find.byType(CryButton)).url,
        'https://cries.test/25.ogg',
      );
    });

    testWidgets('shows the entry in the card on narrow and wide panes', (
      tester,
    ) async {
      // Arrange
      await pumpContent(tester, pokedexEntry: entry());
      final narrow = tester.widget<PokemonInfoCard>(
        find.byType(PokemonInfoCard),
      );

      // Act
      await pumpContent(
        tester,
        pokedexEntry: entry(),
        size: const Size(1000, 800),
      );

      // Assert
      final wide = tester.widget<PokemonInfoCard>(find.byType(PokemonInfoCard));
      expect([narrow.entry, wide.entry], [entry(), entry()]);
    });

    testWidgets('paints the background in the color of the first type', (
      tester,
    ) async {
      // Arrange
      await pumpContent(tester);
      final context = tester.element(find.byType(PokemonDetailContent));

      // Act
      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));

      // Assert
      expect(scaffold.backgroundColor, context.typeColors.of('electric'));
    });

    testWidgets('stacks artwork and information on narrow panes', (
      tester,
    ) async {
      // Act
      await pumpContent(tester);

      // Assert
      final artwork = tester.getCenter(find.byType(PokemonArtwork));
      final info = tester.getCenter(find.byType(PokemonInfoCard));
      expect(artwork.dy, lessThan(info.dy));
    });

    testWidgets('puts artwork and information side by side on wide panes', (
      tester,
    ) async {
      // Act
      await pumpContent(tester, size: const Size(1000, 700));

      // Assert
      final artwork = tester.getCenter(find.byType(PokemonArtwork));
      final info = tester.getCenter(find.byType(PokemonInfoCard));
      expect(artwork.dx, lessThan(info.dx));
    });

    testWidgets('refreshes when the information is pulled down', (
      tester,
    ) async {
      // Arrange
      var refreshes = 0;
      await pumpContent(tester, onRefresh: () async => refreshes++);

      // Act
      await tester.fling(
        find.byType(PokemonArtwork),
        const Offset(0, 400),
        1000,
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      // Assert
      expect(refreshes, 1);
    });

    testWidgets('warns when it shows stored data', (tester) async {
      // Act
      await pumpContent(tester, isShowingStoredData: true);

      // Assert
      expect(find.byType(OfflineBanner), findsOneWidget);
    });

    testWidgets('hides the back button beside the list', (tester) async {
      // Act
      await pumpContent(tester, isTwoPane: true);

      // Assert
      expect(
        tester.widget<AppBar>(find.byType(AppBar)).automaticallyImplyLeading,
        isFalse,
      );
    });

    testWidgets('falls back to the pixelated sprite without artwork', (
      tester,
    ) async {
      // Arrange
      final base = detail(25);
      final pokemon = PokemonDetail(
        summary: base.summary,
        artworkUrl: null,
        heightInMeters: base.heightInMeters,
        weightInKilograms: base.weightInKilograms,
        baseExperience: base.baseExperience,
        types: const [],
        stats: base.stats,
        abilities: base.abilities,
      );

      // Act
      await pumpContent(tester, pokemon: pokemon);

      // Assert
      final image = tester.widget<PokemonImage>(find.byType(PokemonImage));
      expect(image.url, 'https://sprites/25.png');
      expect(image.pixelated, isTrue);
    });

    testWidgets('refreshes with a click on the web and desktop', (
      tester,
    ) async {
      // Arrange
      var refreshes = 0;
      await pumpContent(tester, onRefresh: () async => refreshes++);

      // Act
      await tester.tap(find.byTooltip('Refresh'));
      await tester.pump();

      // Assert
      expect(refreshes, 1);
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
  });
}
