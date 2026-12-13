import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/layout/list_detail_scope.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

void main() {
  late BuildContext captured;

  Widget capture(BuildContext context) {
    captured = context;
    return const SizedBox();
  }

  group('ListDetailScope', () {
    testWidgets('reports one pane and no selection without a scope', (
      tester,
    ) async {
      // Arrange
      await tester.pumpWidget(Builder(builder: capture));

      // Act
      final isTwoPane = ListDetailScope.isTwoPaneOf(captured);
      final isSelected = ListDetailScope.isSelected(captured, 1);

      // Assert
      expect(isTwoPane, isFalse);
      expect(isSelected, isFalse);
    });

    testWidgets('selects only the open Pokémon on two panes', (tester) async {
      // Arrange
      await tester.pumpWidget(
        ListDetailScope(
          isTwoPane: true,
          selectedId: 25,
          child: Builder(builder: capture),
        ),
      );

      // Act
      final selected = ListDetailScope.isSelected(captured, 25);
      final other = ListDetailScope.isSelected(captured, 1);

      // Assert
      expect(ListDetailScope.isTwoPaneOf(captured), isTrue);
      expect(selected, isTrue);
      expect(other, isFalse);
    });

    testWidgets('selects nothing on one pane', (tester) async {
      // Arrange
      await tester.pumpWidget(
        ListDetailScope(
          isTwoPane: false,
          selectedId: 25,
          child: Builder(builder: capture),
        ),
      );

      // Act
      final selected = ListDetailScope.isSelected(captured, 25);

      // Assert
      expect(selected, isFalse);
    });

    test('notifies when the layout or the selection changes', () {
      // Arrange
      const scope = ListDetailScope(
        isTwoPane: true,
        selectedId: 1,
        child: SizedBox(),
      );

      // Act & Assert
      expect(
        scope.updateShouldNotify(
          const ListDetailScope(
            isTwoPane: true,
            selectedId: 1,
            child: SizedBox(),
          ),
        ),
        isFalse,
      );
      expect(
        scope.updateShouldNotify(
          const ListDetailScope(
            isTwoPane: false,
            selectedId: 1,
            child: SizedBox(),
          ),
        ),
        isTrue,
      );
      expect(
        scope.updateShouldNotify(
          const ListDetailScope(
            isTwoPane: true,
            selectedId: 2,
            child: SizedBox(),
          ),
        ),
        isTrue,
      );
    });
  });
}
