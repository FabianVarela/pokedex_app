import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  PokedexLensPainter findPainter(WidgetTester tester) {
    final paint = tester.widget<CustomPaint>(
      find.descendant(
        of: find.byType(PokedexLens),
        matching: find.byType(CustomPaint),
      ),
    );
    return paint.painter! as PokedexLensPainter;
  }

  group('PokedexLens', () {
    testWidgets('paints the lens of the theme, unlit', (tester) async {
      // Act
      await tester.pumpApp(const PokedexLens(size: 64));

      // Assert
      final painter = findPainter(tester);
      expect(painter.lens, AppDevice.light.lens);
      expect(painter.ring, AppDevice.light.lensRing);
      expect(painter.glow, 0);
      expect(
        tester.getSize(
          find.descendant(
            of: find.byType(PokedexLens),
            matching: find.byType(CustomPaint),
          ),
        ),
        const Size.square(64),
      );
    });

    testWidgets('pulses while it is active', (tester) async {
      // Arrange
      await tester.pumpApp(const PokedexLens(isActive: true));

      // Act
      await tester.pump(MotionTokens.long ~/ 2);

      // Assert
      expect(findPainter(tester).glow, inExclusiveRange(0, 1));
      expect(tester.hasRunningAnimations, isTrue);
    });

    testWidgets('stays lit without pulsing when motion is reduced', (
      tester,
    ) async {
      // Act
      await tester.pumpApp(
        const PokedexLens(isActive: true),
        disableAnimations: true,
      );

      // Assert
      expect(findPainter(tester).glow, 1);
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('goes out when it stops being active', (tester) async {
      // Arrange
      await tester.pumpApp(const PokedexLens(isActive: true));
      await tester.pump(MotionTokens.short);

      // Act
      await tester.pumpApp(const PokedexLens());

      // Assert
      expect(findPainter(tester).glow, 0);
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('keeps pulsing when rebuilt while active', (tester) async {
      // Arrange
      await tester.pumpApp(const PokedexLens(isActive: true));
      await tester.pump(MotionTokens.short);

      // Act
      await tester.pumpApp(const PokedexLens(size: 64, isActive: true));
      await tester.pump(MotionTokens.short);

      // Assert
      expect(tester.hasRunningAnimations, isTrue);
    });
  });

  group('PokedexLensPainter', () {
    PokedexLensPainter painter({double glow = 0, Color lens = Colors.blue}) {
      return PokedexLensPainter(
        lens: lens,
        lensShade: Colors.indigo,
        ring: Colors.white,
        glowColor: Colors.cyan,
        glow: glow,
      );
    }

    test('repaints only when the glow or a color changes', () {
      // Act & Assert
      expect(painter().shouldRepaint(painter()), isFalse);
      expect(painter().shouldRepaint(painter(glow: 0.5)), isTrue);
      expect(painter().shouldRepaint(painter(lens: Colors.red)), isTrue);
    });
  });
}
