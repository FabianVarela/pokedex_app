import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  late TextEditingController controller;
  late List<String> changes;

  Future<void> pumpField(WidgetTester tester) {
    return tester.pumpApp(
      PokedexSearchField(
        controller: controller,
        hintText: 'Buscar',
        clearTooltip: 'Limpiar',
        onChanged: changes.add,
      ),
    );
  }

  setUp(() {
    controller = TextEditingController();
    changes = [];
  });

  tearDown(() => controller.dispose());

  group('PokedexSearchField', () {
    testWidgets('reports what is typed', (tester) async {
      // Arrange
      await pumpField(tester);

      // Act
      await tester.enterText(find.byType(TextField), 'pika');

      // Assert
      expect(changes, ['pika']);
      expect(find.text('Buscar'), findsOneWidget);
    });

    testWidgets('shows the clear button only with text', (tester) async {
      // Arrange
      await pumpField(tester);
      final before = find.byTooltip('Limpiar').evaluate().length;

      // Act
      await tester.enterText(find.byType(TextField), 'pika');
      await tester.pump();

      // Assert
      expect(before, 0);
      expect(find.byTooltip('Limpiar'), findsOneWidget);
    });

    testWidgets('clears the text and reports it', (tester) async {
      // Arrange
      await pumpField(tester);
      await tester.enterText(find.byType(TextField), 'pika');
      await tester.pump();

      // Act
      await tester.tap(find.byTooltip('Limpiar'));
      await tester.pump();

      // Assert
      expect(controller.text, isEmpty);
      expect(changes.last, isEmpty);
      expect(find.byTooltip('Limpiar'), findsNothing);
    });
  });
}
