import 'package:duo_kit/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_app/app/view/list_detail_shell.dart';
import 'package:pokedex_app/app/widgets/select_pokemon_view.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  const list = Text('list');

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
      final sizes = [
        for (final text in ['list', 'detail'])
          MediaQuery.sizeOf(tester.element(find.text(text))).width,
      ];
      expect(sizes, [ListDetailShell.listWidth, 1024 - 381]);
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
