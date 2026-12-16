import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:duo_kit/duo_kit.dart';
import 'package:duo_kit/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/router/app_router.dart';
import 'package:pokedex_app/app/view/app_shell.dart';
import 'package:pokedex_app/app/view/fold_shell.dart';
import 'package:pokedex_app/app/widgets/select_pokemon_view.dart';
import 'package:pokedex_app/features/favorites/favorites.dart';
import 'package:pokedex_app/features/not_found/not_found.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon_list/pokemon_list.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  late MockPokemonRepository repository;

  Future<void> pumpRouter(
    WidgetTester tester, {
    String initialLocation = '/',
    Size size = const Size(400, 800),
    FoldTestPose? pose,
    FoldVerticalBarEdge verticalBarEdge = .unspecified,
    bool hasHinge = false,
  }) async {
    await tester.pumpRouterApp(
      AppRouter.create(initialLocation: initialLocation),
      dependencies: TestDependencies(pokemonRepository: repository),
      size: size,
      pose: pose,
      verticalBarEdge: verticalBarEdge,
      hasHinge: hasHinge,
    );
    await tester.pump();
  }

  Future<void> settleTransition(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  setUp(() {
    repository = MockPokemonRepository();
    when(
      () => repository.getPage(
        offset: any(named: 'offset'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) => Stream.value(Right(page([1, 25], hasMore: false))));
    when(() => repository.getDetail(id: any(named: 'id')))
        .thenAnswer((_) => const Stream.empty());
  });

  group('AppRouter', () {
    testWidgets('opens the list at the root', (tester) async {
      // Act
      await pumpRouter(tester);

      // Assert
      expect(find.byType(PokemonListView), findsOneWidget);
      expect(find.byType(NavigationBar), findsOneWidget);
    });

    testWidgets('uses a navigation rail beyond phones', (tester) async {
      // Act
      await pumpRouter(tester, size: const Size(768, 1024));

      // Assert
      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
    });

    testWidgets(
      'puts the navigation rail in the strip of the system',
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      (tester) async {
        // Act
        await pumpRouter(tester, pose: .duoCover);

        // Assert
        final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
        expect(rail.labelType, NavigationRailLabelType.all);
        expect(
          find.descendant(
            of: find.byType(FoldScaffold),
            matching: find.byType(NavigationRail),
          ),
          findsOneWidget,
        );
        expect(find.byType(NavigationBar), findsNothing);
      },
    );

    testWidgets(
      'shows only the icons of the rail in a short strip',
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      (tester) async {
        // Act
        await pumpRouter(tester, pose: .duoCoverLandscapeLeft);

        // Assert
        final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
        expect(rail.labelType, NavigationRailLabelType.none);
      },
    );

    testWidgets('keeps the navigation at the bottom without room for a bar', (
      tester,
    ) async {
      // Act
      await pumpRouter(
        tester,
        pose: .duoInnerPortrait,
        verticalBarEdge: .leading,
      );

      // Assert
      expect(
        find.descendant(
          of: find.byType(FoldScaffold),
          matching: find.byType(NavigationBar),
        ),
        findsOneWidget,
      );
    });

    testWidgets(
      'keeps the list beside the detail on a foldable with a strip',
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      (tester) async {
        // Act
        await pumpRouter(tester, pose: .duoInnerLandscape);

        // Assert
        expect(find.byType(PokemonListView), findsOneWidget);
        expect(find.byType(SelectPokemonView), findsOneWidget);
        expect(find.byType(NavigationRail), findsOneWidget);
      },
    );

    testWidgets('switches to the favorites tab', (tester) async {
      // Arrange
      await pumpRouter(tester);

      // Act
      await tester.tap(find.text('Favorites'));
      await settleTransition(tester);

      // Assert
      expect(find.byType(FavoritesView), findsOneWidget);
      expect(find.byType(PokemonListView), findsNothing);
    });

    testWidgets('keeps the open detail when the tab comes back', (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, initialLocation: '/pokemon/25');
      await tester.tap(find.text('Favorites'));
      await settleTransition(tester);

      // Act
      await tester.tap(find.text('Pokédex'));
      await settleTransition(tester);

      // Assert
      expect(find.byType(PokemonDetailPage), findsOneWidget);
    });

    testWidgets('goes back to the list when the open tab is tapped', (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, initialLocation: '/pokemon/25');

      // Act
      await tester.tap(find.text('Pokédex'));
      await settleTransition(tester);

      // Assert
      expect(find.byType(PokemonDetailPage), findsNothing);
      expect(find.byType(PokemonListView), findsOneWidget);
    });

    testWidgets('opens a detail from the favorites tab', (tester) async {
      // Act
      await pumpRouter(tester, initialLocation: '/favorites/pokemon/25');

      // Assert
      expect(find.byType(PokemonDetailPage), findsOneWidget);
      verify(() => repository.getDetail(id: 25)).called(1);
    });

    testWidgets('shows the not found page for an unknown address', (
      tester,
    ) async {
      // Act
      await pumpRouter(tester, initialLocation: '/missingno');

      // Assert
      expect(find.byType(NotFoundPage), findsOneWidget);
      expect(find.text('Page not found'), findsOneWidget);
    });

    testWidgets('goes back to the list from the not found page', (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, initialLocation: '/missingno');

      // Act
      await tester.tap(find.text('Go to the Pokédex'));
      await settleTransition(tester);

      // Assert
      expect(find.byType(PokemonListView), findsOneWidget);
    });

    testWidgets('opens the detail from a link', (tester) async {
      // Act
      await pumpRouter(tester, initialLocation: '/pokemon/25');

      // Assert
      expect(find.byType(PokemonDetailPage), findsOneWidget);
      expect(find.byType(PokemonListView), findsNothing);
      verify(() => repository.getDetail(id: 25)).called(1);
    });

    for (final address in [
      '/pokemon/0',
      '/pokemon/025',
      '/pokemon/pikachu',
      '/pokemon/123456',
      '/favorites/pokemon/0',
      '/favorites/pokemon/pikachu',
    ]) {
      testWidgets('shows the not found page for $address', (tester) async {
        // Act
        await pumpRouter(tester, initialLocation: address);

        // Assert
        expect(find.byType(NotFoundPage), findsOneWidget);
        expect(find.byType(PokemonDetailPage), findsNothing);
      });
    }

    testWidgets('pushes the detail over the list on one pane', (tester) async {
      // Arrange
      await pumpRouter(tester);

      // Act
      await tester.tap(find.byType(PokemonCard).last);
      await settleTransition(tester);

      // Assert
      expect(find.byType(PokemonDetailPage), findsOneWidget);
      expect(find.byType(BackButton), findsOneWidget);
    });

    testWidgets('keeps the list beside the detail on two panes', (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, size: const Size(1280, 800));
      expect(find.byType(SelectPokemonView), findsOneWidget);

      // Act
      await tester.tap(find.byType(PokemonCard).last);
      await tester.pump();

      // Assert
      expect(find.byType(PokemonListView), findsOneWidget);
      expect(find.byType(PokemonDetailPage), findsOneWidget);
      expect(find.byType(SelectPokemonView), findsNothing);
      final cards = tester.widgetList<PokemonCard>(find.byType(PokemonCard));
      expect([for (final card in cards) card.isSelected], [false, true]);
    });

    testWidgets('changes the detail beside the list to another Pokémon', (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, size: const Size(1280, 800));
      await tester.tap(find.byType(PokemonCard).first);
      await tester.pump();

      // Act
      await tester.tap(find.byType(PokemonCard).last);
      await tester.pump();

      // Assert
      final detail = tester.widget<PokemonDetailPage>(
        find.byType(PokemonDetailPage),
      );
      expect(detail.id, 25);
      verify(() => repository.getDetail(id: 25)).called(1);
    });
  });

  group('AppShell on iOS', () {
    final iOS = TargetPlatformVariant.only(TargetPlatform.iOS);

    for (final size in const [
      Size(390, 844),
      Size(844, 390),
      Size(1024, 768),
    ]) {
      testWidgets(
        'keeps the plain design beyond foldables at $size',
        variant: iOS,
        (tester) async {
          // Act
          await pumpRouter(tester, size: size);

          // Assert
          expect(find.byType(FoldScaffold), findsNothing);
          expect(find.byType(Switch), findsNothing);
          expect(find.byType(PokedexLid), findsNothing);
          expect(
            find.ancestor(
              of: find.byType(PokemonListView),
              matching: find.byType(InsetScreen),
            ),
            size.width >= 900 ? findsOneWidget : findsNothing,
          );
          expect(
            find.byType(PokedexHinge),
            size.width >= 900 ? findsOneWidget : findsNothing,
          );
        },
      );
    }

    testWidgets('lays the rail in the strip on the red shell', variant: iOS, (
      tester,
    ) async {
      // Act
      await pumpRouter(tester, pose: .duoCover);

      // Assert
      final theme = tester.widget<NavigationRailTheme>(
        find.ancestor(
          of: find.byType(NavigationRail),
          matching: find.byType(NavigationRailTheme),
        ),
      );
      expect(theme.data.backgroundColor, AppDevice.light.shell);
      expect(
        tester
            .widget<ColoredBox>(
              find
                  .ancestor(
                    of: find.byType(NavigationRail),
                    matching: find.byType(ColoredBox),
                  )
                  .first,
            )
            .color,
        AppDevice.light.shell,
      );
    });

    testWidgets('frames the screen of the cover on the shell', variant: iOS, (
      tester,
    ) async {
      // Act
      await pumpRouter(tester, pose: .duoCover);

      // Assert
      expect(
        find.ancestor(
          of: find.byType(PokemonListView),
          matching: find.byType(InsetScreen),
        ),
        findsOneWidget,
      );
    });

    testWidgets('frames each pane once on the inner display', variant: iOS, (
      tester,
    ) async {
      // Act
      await pumpRouter(tester, pose: .duoInnerLandscape);

      // Assert
      expect(find.byType(InsetScreen), findsNWidgets(2));
    });

    testWidgets('keeps the tabs when the device opens', variant: iOS, (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, pose: .duoCover);
      final tabs = tester.state(find.byType(StatefulNavigationShell));

      // Act
      tester.view.physicalSize = FoldTestPose.duoInnerLandscape.data.size;
      await settleTransition(tester);

      // Assert
      expect(tester.state(find.byType(StatefulNavigationShell)), same(tabs));
    });

    testWidgets('closes the lid over the cover with the switch', variant: iOS, (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, pose: .duoCover);

      // Act
      await tester.tap(find.byType(Switch));
      await settleTransition(tester);

      // Assert
      expect(find.byType(PokedexLid), findsOneWidget);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);
    });

    testWidgets('opens the lid when it is tapped', variant: iOS, (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, pose: .duoCover);
      await tester.tap(find.byType(Switch));
      await settleTransition(tester);

      // Act
      await tester.tap(find.byType(PokedexLid));
      await settleTransition(tester);

      // Assert
      expect(find.byType(PokedexLid), findsNothing);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);
    });

    testWidgets('opens the lid when a tab is chosen', variant: iOS, (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, pose: .duoCover);
      await tester.tap(find.byType(Switch));
      await settleTransition(tester);

      // Act
      await tester.tap(find.byIcon(Icons.favorite_border));
      await settleTransition(tester);

      // Assert
      expect(find.byType(PokedexLid), findsNothing);
      expect(find.byType(FavoritesView), findsOneWidget);
    });

    testWidgets('offers the lid only on the cover', variant: iOS, (
      tester,
    ) async {
      // Act
      await pumpRouter(tester, pose: .duoInnerLandscape);

      // Assert
      expect(find.byType(Switch), findsNothing);
    });

    testWidgets('opens the lid when the device opens', variant: iOS, (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester, pose: .duoCover);
      await tester.tap(find.byType(Switch));
      await settleTransition(tester);

      // Act
      tester.view.physicalSize = FoldTestPose.duoInnerLandscape.data.size;
      await settleTransition(tester);
      tester.view.physicalSize = FoldTestPose.duoCover.data.size;
      await settleTransition(tester);

      // Assert
      expect(find.byType(PokedexLid), findsNothing);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);
    });
  });

  group('AppShell on an Android foldable', () {
    const inner = Size(852, 883);
    const cover = Size(443, 970);
    const fold = DisplayFeature(
      bounds: Rect.fromLTWH(426, 0, 0, 883),
      type: DisplayFeatureType.fold,
      state: DisplayFeatureState.postureFlat,
    );

    void setDisplay(WidgetTester tester, Size size) {
      tester.view.display
        ..size = size
        ..devicePixelRatio = 1;
      addTearDown(tester.view.display.reset);
    }

    testWidgets('lays the rail on the red shell when open', (tester) async {
      // Arrange
      setDisplay(tester, inner);
      tester.view.displayFeatures = const [fold];

      // Act
      await pumpRouter(tester, size: inner, hasHinge: true);

      // Assert
      final theme = NavigationRailTheme.of(
        tester.element(find.byType(NavigationRail)),
      );
      expect(theme.backgroundColor, AppDevice.light.shell);
      expect(find.byType(VerticalDivider), findsNothing);
      expect(find.byType(InsetScreen), findsNWidgets(2));
      expect(find.byType(Switch), findsNothing);
    });

    testWidgets('frames the cover with the bar on the shell', (tester) async {
      // Arrange
      setDisplay(tester, cover);

      // Act
      await pumpRouter(tester, size: cover, hasHinge: true);

      // Assert
      final theme = NavigationBarTheme.of(
        tester.element(find.byType(NavigationBar)),
      );
      expect(theme.backgroundColor, AppDevice.light.shell);
      expect(find.byType(InsetScreen), findsOneWidget);
    });

    testWidgets('closes and opens the lid over the cover', (tester) async {
      // Arrange
      setDisplay(tester, cover);
      await pumpRouter(tester, size: cover, hasHinge: true);

      // Act
      await tester.tap(find.byType(Switch));
      await settleTransition(tester);
      final closedLids = find.byType(PokedexLid).evaluate().length;
      await tester.tap(find.byType(PokedexLid));
      await settleTransition(tester);

      // Assert
      expect(closedLids, 1);
      expect(find.byType(PokedexLid), findsNothing);
    });

    testWidgets('changes the shell and keeps the tabs when it opens', (
      tester,
    ) async {
      // Arrange
      setDisplay(tester, cover);
      await pumpRouter(tester, size: cover, hasHinge: true);
      final tabs = tester.state(find.byType(StatefulNavigationShell));

      // Act
      setDisplay(tester, inner);
      tester.view
        ..displayFeatures = const [fold]
        ..physicalSize = inner;
      await settleTransition(tester);

      // Assert
      expect(find.byType(FoldShell), findsNothing);
      expect(find.byType(AppShell), findsOneWidget);
      expect(tester.state(find.byType(StatefulNavigationShell)), same(tabs));
    });

    testWidgets('keeps the plain design on a phone', (tester) async {
      // Arrange
      setDisplay(tester, cover);

      // Act
      await pumpRouter(tester, size: cover);

      // Assert
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(InsetScreen), findsNothing);
      expect(find.byType(Switch), findsNothing);
    });
  });
}
