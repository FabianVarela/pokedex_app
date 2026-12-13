import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  LinearProgressIndicator findBar(WidgetTester tester) {
    return tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
  }

  group('StatBar', () {
    testWidgets('fills the bar up to the value', (tester) async {
      // Arrange
      await tester.pumpApp(
        const StatBar(label: 'HP', value: 51, maxValue: 102, color: Colors.red),
      );

      // Act
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('HP'), findsOneWidget);
      expect(find.text('051'), findsOneWidget);
      expect(findBar(tester).value, 0.5);
      expect(findBar(tester).color, Colors.red);
    });

    testWidgets('never overflows the bar', (tester) async {
      // Arrange
      await tester.pumpApp(
        const StatBar(label: 'ATK', value: 300, color: Colors.red),
      );

      // Act
      await tester.pumpAndSettle();

      // Assert
      expect(findBar(tester).value, 1);
    });
  });
}
