import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  double cardExtentOf(WidgetTester tester) {
    final grid = tester.widget<SliverGrid>(find.byType(SliverGrid));
    return (grid.gridDelegate as SliverGridDelegateWithMaxCrossAxisExtent)
        .maxCrossAxisExtent;
  }

  Future<void> pumpGrid(WidgetTester tester, {bool compact = false}) {
    return tester.pumpApp(
      CustomScrollView(
        slivers: [
          PokemonSliverGrid(
            itemCount: 3,
            compact: compact,
            itemBuilder: (_, index) => Text('card $index'),
          ),
        ],
      ),
    );
  }

  group('PokemonSliverGrid', () {
    testWidgets('builds a card for each item', (tester) async {
      // Act
      await pumpGrid(tester);

      // Assert
      expect(find.textContaining('card'), findsNWidgets(3));
    });

    testWidgets('uses narrow cards when compact', (tester) async {
      // Act
      await pumpGrid(tester, compact: true);

      // Assert
      expect(cardExtentOf(tester), PokemonSliverGrid.compactCardExtent);
    });

    testWidgets('uses wider cards otherwise', (tester) async {
      // Act
      await pumpGrid(tester);

      // Assert
      expect(cardExtentOf(tester), PokemonSliverGrid.cardExtent);
    });
  });
}
