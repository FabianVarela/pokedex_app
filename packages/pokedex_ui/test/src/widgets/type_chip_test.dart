import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  group('TypeChip', () {
    testWidgets('shows the label in the color of the type', (tester) async {
      // Act
      await tester.pumpApp(
        const TypeChip(type: 'electric', label: 'Eléctrico'),
      );

      // Assert
      final decoration =
          tester
                  .widget<DecoratedBox>(
                    find.descendant(
                      of: find.byType(TypeChip),
                      matching: find.byType(DecoratedBox),
                    ),
                  )
                  .decoration
              as BoxDecoration;
      final text = tester.widget<Text>(find.text('Eléctrico'));
      expect(decoration.color, TypeColorTokens.byType['electric']);
      expect(text.style?.color, ColorTokens.gray900);
    });
  });
}
