import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  PokedexLidPainter findPainter(WidgetTester tester) {
    final paint = tester.widget<CustomPaint>(
      find
          .descendant(
            of: find.byType(PokedexLid),
            matching: find.byType(CustomPaint),
          )
          .first,
    );
    return paint.painter! as PokedexLidPainter;
  }

  PokedexLidPainter painter({Color shell = Colors.red, double unit = 100}) {
    return PokedexLidPainter(
      shell: shell,
      edge: Colors.black,
      catchColor: Colors.yellow,
      bandHeight: 30,
      unit: unit,
    );
  }

  group('PokedexLid', () {
    testWidgets('paints the lid in the colors of the shell', (tester) async {
      // Act
      await tester.pumpApp(const PokedexLid());

      // Assert
      final painter = findPainter(tester);
      expect(painter.shell, AppDevice.light.shell);
      expect(painter.edge, AppDevice.light.shellEdge);
      expect(painter.catchColor, AppDevice.light.lightYellow);
    });

    testWidgets('sizes the lens by the shorter side', (tester) async {
      // Act
      await tester.pumpApp(
        const Center(
          child: SizedBox(width: 200, height: 400, child: PokedexLid()),
        ),
      );

      // Assert
      final lens = tester.widget<PokedexLens>(find.byType(PokedexLens));
      expect(lens.size, 200 * 0.22);
      expect(findPainter(tester).unit, 200);
    });

    testWidgets('passes on the lit light and the lens', (tester) async {
      // Act
      await tester.pumpApp(
        const PokedexLid(lit: PokedexLight.green, isLensActive: true),
      );

      // Assert
      expect(
        tester.widget<StatusLights>(find.byType(StatusLights)).lit,
        PokedexLight.green,
      );
      expect(
        tester.widget<PokedexLens>(find.byType(PokedexLens)).isActive,
        true,
      );
    });
  });

  group('PokedexLidPainter', () {
    test('repaints only when a color or a size changes', () {
      // Act & Assert
      expect(painter().shouldRepaint(painter()), isFalse);
      expect(painter().shouldRepaint(painter(shell: Colors.blue)), isTrue);
      expect(painter().shouldRepaint(painter(unit: 50)), isTrue);
    });
  });
}
