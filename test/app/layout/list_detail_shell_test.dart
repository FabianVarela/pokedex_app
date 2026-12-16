import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:duo_kit/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/view/list_detail_shell.dart';
import 'package:pokedex_app/app/widgets/select_pokemon_view.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  const list = Text('list');
  final spacing = AppTheme.light.extension<AppSpacing>()!;

  Finder screenOf(String text) {
    return find.ancestor(
      of: find.text(text),
      matching: find.byType(InsetScreen),
    );
  }

  Future<void> pumpShell(
    WidgetTester tester, {
    Size size = const Size(400, 800),
    FoldTestPose? pose,
  }) async {
    await tester.pumpApp(
      const ListDetailShell(selectedId: 25, list: list, child: Text('detail')),
      size: size,
      pose: pose,
    );
    await tester.pump();
  }

  group('ListDetailShell', () {
    testWidgets('shows only the page when two panes do not fit', (
      tester,
    ) async {
      // Act
      await pumpShell(tester, size: const Size(768, 1024));

      // Assert
      expect(find.text('detail'), findsOneWidget);
      expect(find.text('list'), findsNothing);
    });

    testWidgets('keeps the list beside the page when two panes fit', (
      tester,
    ) async {
      // Act
      await pumpShell(tester, size: const Size(1024, 768));

      // Assert
      expect(find.text('detail'), findsOneWidget);
      final listPane = find.ancestor(
        of: find.text('list'),
        matching: find.byType(SizedBox),
      );
      expect(tester.getSize(listPane.first).width, ListDetailShell.listWidth);
    });

    testWidgets('widens the list on large windows', (tester) async {
      // Act
      await pumpShell(tester, size: const Size(1440, 900));

      // Assert
      final listPane = find.ancestor(
        of: find.text('list'),
        matching: find.byType(SizedBox),
      );
      expect(
        tester.getSize(listPane.first).width,
        ListDetailShell.largeListWidth,
      );
    });

    testWidgets('keeps the list and the page apart from the fold of a book', (
      tester,
    ) async {
      // Act
      await pumpShell(tester, pose: .duoHalfOpenedLandscape);

      // Assert
      final fold =
          FoldTestPose.duoHalfOpenedLandscape.data.displayFeatures.last.bounds;
      expect(
        tester.getRect(find.text('list')).right,
        lessThanOrEqualTo(fold.left),
      );
      expect(
        tester.getRect(find.text('detail')).left,
        greaterThanOrEqualTo(fold.right),
      );
    });

    testWidgets('puts the page above the list on a laptop', (tester) async {
      // Act
      await pumpShell(tester, pose: .duoHalfOpenedPortrait);

      // Assert
      final fold =
          FoldTestPose.duoHalfOpenedPortrait.data.displayFeatures.last.bounds;
      expect(
        tester.getRect(find.text('detail')).bottom,
        lessThanOrEqualTo(fold.top),
      );
      expect(
        tester.getRect(find.text('list')).top,
        greaterThanOrEqualTo(fold.bottom),
      );
    });

    testWidgets('gives each pane its own size', (tester) async {
      // Act
      await pumpShell(tester, size: const Size(1024, 768));

      // Assert
      for (final text in ['list', 'detail']) {
        final screen = find.ancestor(
          of: find.text(text),
          matching: find.byType(InsetScreen),
        );
        final frame = tester.widget<InsetScreen>(screen).bezel * 2;
        expect(
          MediaQuery.sizeOf(tester.element(find.text(text))),
          tester.getSize(screen) - Offset(frame, frame) as Size,
        );
      }
    });

    testWidgets('frames each pane on the shell with the hinge between', (
      tester,
    ) async {
      // Act
      await pumpShell(tester, size: const Size(1024, 768));

      // Assert
      expect(find.byType(InsetScreen), findsNWidgets(2));
      expect(find.byType(PokedexHinge), findsOneWidget);
      expect(find.byType(VerticalDivider), findsNothing);
    });

    testWidgets('lets the fold take the place of the hinge', (tester) async {
      // Act
      await pumpShell(tester, pose: .duoHalfOpenedLandscape);

      // Assert
      expect(find.byType(InsetScreen), findsNWidgets(2));
      expect(find.byType(PokedexHinge), findsNothing);
    });

    testWidgets('meets the panes at the middle of a flat iPhone Duo', (
      tester,
    ) async {
      // Act
      await pumpShell(tester, pose: .duoInnerLandscape);

      // Assert
      final middle = FoldTestPose.duoInnerLandscape.data.size.width / 2;
      expect(
        tester.getRect(screenOf('list')).right,
        moreOrLessEquals(middle - spacing.md / 2),
      );
      expect(
        tester.getRect(screenOf('detail')).left,
        moreOrLessEquals(middle + spacing.md / 2),
      );
      expect(find.byType(PokedexHinge), findsNothing);
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

    for (final state in const [
      DisplayFeatureState.postureFlat,
      DisplayFeatureState.postureHalfOpened,
    ]) {
      testWidgets('keeps a gap at the fold of Android in ${state.name}', (
        tester,
      ) async {
        // Arrange
        tester.view.displayFeatures = [
          DisplayFeature(
            bounds: const Rect.fromLTWH(600, 0, 0, 768),
            type: DisplayFeatureType.fold,
            state: state,
          ),
        ];

        // Act
        await pumpShell(tester, size: const Size(1024, 768));

        // Assert
        expect(
          tester.getRect(screenOf('list')).right,
          moreOrLessEquals(600 - spacing.md / 2),
        );
        expect(
          tester.getRect(screenOf('detail')).left,
          moreOrLessEquals(600 + spacing.md / 2),
        );
      });
    }

    testWidgets('keeps a gap at the fold of an Android laptop', (tester) async {
      // Arrange
      tester.view.displayFeatures = const [
        DisplayFeature(
          bounds: Rect.fromLTWH(0, 384, 1024, 0),
          type: DisplayFeatureType.fold,
          state: DisplayFeatureState.postureHalfOpened,
        ),
      ];

      // Act
      await pumpShell(tester, size: const Size(1024, 768));

      // Assert
      expect(
        tester.getRect(screenOf('detail')).bottom,
        moreOrLessEquals(384 - spacing.md / 2),
      );
      expect(
        tester.getRect(screenOf('list')).top,
        moreOrLessEquals(384 + spacing.md / 2),
      );
    });

    testWidgets('keeps the hinge on a flat fold across the window', (
      tester,
    ) async {
      // Arrange
      tester.view.displayFeatures = const [
        DisplayFeature(
          bounds: Rect.fromLTWH(0, 384, 1024, 0),
          type: DisplayFeatureType.fold,
          state: DisplayFeatureState.postureFlat,
        ),
      ];

      // Act
      await pumpShell(tester, size: const Size(1024, 768));

      // Assert
      expect(find.byType(PokedexHinge), findsOneWidget);
      expect(tester.getSize(screenOf('list')).width, ListDetailShell.listWidth);
    });

    testWidgets('shares the layout with the panes', (tester) async {
      // Act
      await pumpShell(tester, size: const Size(1024, 768));

      // Assert
      final scope = tester.widget<ListDetailScope>(
        find.byType(ListDetailScope),
      );
      expect(scope.isTwoPane, isTrue);
      expect(scope.selectedId, 25);
    });
  });

  group('ListDetailHome', () {
    testWidgets('shows the list on one pane', (tester) async {
      // Act
      await tester.pumpApp(const ListDetailHome(list: list));

      // Assert
      expect(find.text('list'), findsOneWidget);
    });

    testWidgets('asks to pick a Pokémon beside the list', (tester) async {
      // Act
      await tester.pumpApp(
        const ListDetailScope(
          isTwoPane: true,
          child: ListDetailHome(list: list),
        ),
      );

      // Assert
      expect(find.byType(SelectPokemonView), findsOneWidget);
      expect(find.text('list'), findsNothing);
    });
  });
}
