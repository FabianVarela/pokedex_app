import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  CustomPaint findPainter(WidgetTester tester) {
    return tester.widget<CustomPaint>(
      find.descendant(
        of: find.byType(PokeballIcon),
        matching: find.byType(CustomPaint),
      ),
    );
  }

  group('PokeballIcon', () {
    testWidgets('paints at the given size and color', (tester) async {
      // Act
      await tester.pumpApp(const PokeballIcon(size: 48, color: Colors.red));

      // Assert
      final paint = findPainter(tester);
      expect(paint.size, const Size.square(48));
      expect((paint.painter! as PokeballPainter).color, Colors.red);
    });

    testWidgets('takes the color of the icon theme by default', (tester) async {
      // Act
      await tester.pumpApp(
        const IconTheme(
          data: IconThemeData(color: Colors.green),
          child: PokeballIcon(),
        ),
      );

      // Assert
      expect(
        (findPainter(tester).painter! as PokeballPainter).color,
        Colors.green,
      );
    });

    testWidgets('falls back to black without an icon color', (tester) async {
      // Act
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: IconTheme(data: IconThemeData(), child: PokeballIcon()),
        ),
      );

      // Assert
      expect(
        (findPainter(tester).painter! as PokeballPainter).color,
        Colors.black,
      );
    });
  });

  group('PokeballPainter', () {
    test('repaints only when the color changes', () {
      // Arrange
      final painter = PokeballPainter(color: Colors.red);

      // Act & Assert
      expect(
        painter.shouldRepaint(PokeballPainter(color: Colors.red)),
        isFalse,
      );
      expect(
        painter.shouldRepaint(PokeballPainter(color: Colors.blue)),
        isTrue,
      );
    });
  });
}
