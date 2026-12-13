import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/widgets/offline_banner.dart';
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
    bool isShowingStoredData = false,
    bool isTwoPane = false,
    Size size = const Size(400, 900),
    RefreshCallback? onRefresh,
  }) {
    return tester.pumpApp(
      ListDetailScope(
        isTwoPane: isTwoPane,
        child: PokemonDetailContent(
          detail: pokemon ?? detail(25),
          isShowingStoredData: isShowingStoredData,
          onRefresh: onRefresh ?? () async {},
        ),
      ),
      size: size,
    );
  }

  group('PokemonDetailContent', () {
    testWidgets('titles the detail with the name and the number', (
      tester,
    ) async {
      // Act
      await pumpContent(tester);

      // Assert
      expect(find.text('Pokemon 25'), findsOneWidget);
      expect(find.text('#025'), findsOneWidget);
      expect(find.byType(FavoriteButton), findsOneWidget);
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
