import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  group('PokedexHinge', () {
    testWidgets('shades the shell from its edges to its middle', (
      tester,
    ) async {
      // Act
      await tester.pumpApp(const PokedexHinge(width: 24));

      // Assert
      final box = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byType(PokedexHinge),
          matching: find.byType(DecoratedBox),
        ),
      );
      final gradient = (box.decoration as BoxDecoration).gradient!;
      expect(gradient.colors, [
        AppDevice.light.shellEdge,
        AppDevice.light.shell,
        AppDevice.light.shellEdge,
      ]);
      expect(tester.getSize(find.byType(PokedexHinge)).width, 24);
    });
  });
}
