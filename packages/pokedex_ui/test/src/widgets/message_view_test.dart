import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  group('MessageView', () {
    testWidgets('shows the title, message and action', (tester) async {
      // Arrange
      var retries = 0;
      await tester.pumpApp(
        MessageView(
          title: 'Sin conexión',
          message: 'Revisa tu red',
          actionLabel: 'Reintentar',
          onAction: () => retries++,
        ),
      );

      // Act
      await tester.tap(find.text('Reintentar'));

      // Assert
      expect(find.text('Sin conexión'), findsOneWidget);
      expect(find.text('Revisa tu red'), findsOneWidget);
      expect(find.byType(PokeballIcon), findsOneWidget);
      expect(retries, 1);
    });

    testWidgets('shows only the title when there is nothing else', (
      tester,
    ) async {
      // Act
      await tester.pumpApp(
        const MessageView(
          title: 'Sin resultados',
          illustration: Icon(Icons.search),
        ),
      );

      // Assert
      expect(find.text('Sin resultados'), findsOneWidget);
      expect(find.byType(FilledButton), findsNothing);
      expect(find.byIcon(Icons.search), findsOneWidget);
      expect(find.byType(PokeballIcon), findsNothing);
    });
  });
}
