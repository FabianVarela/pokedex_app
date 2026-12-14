import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  group('InsetScreen', () {
    testWidgets('frames its child with the bottom left corner cut', (
      tester,
    ) async {
      // Act
      await tester.pumpApp(
        const InsetScreen(cornerCut: 32, child: Text('screen')),
      );

      // Assert
      expect(find.text('screen'), findsOneWidget);
      final frame = tester.widget<DecoratedBox>(
        find
            .descendant(
              of: find.byType(InsetScreen),
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      final decoration = frame.decoration as ShapeDecoration;
      final shape = decoration.shape as BeveledRectangleBorder;
      expect(decoration.color, AppDevice.light.bezel);
      expect(
        (shape.borderRadius as BorderRadius).bottomLeft,
        const Radius.circular(32),
      );
    });

    testWidgets('cuts the screen parallel to the frame', (tester) async {
      // Act
      await tester.pumpApp(
        const InsetScreen(cornerCut: 32, child: Text('screen')),
      );

      // Assert
      final clip = tester.widget<ClipPath>(
        find.descendant(
          of: find.byType(InsetScreen),
          matching: find.byType(ClipPath),
        ),
      );
      final shape =
          (clip.clipper! as ShapeBorderClipper).shape as BeveledRectangleBorder;
      expect(
        (shape.borderRadius as BorderRadius).bottomLeft,
        const Radius.circular(32 - 8 * (2 - math.sqrt2)),
      );
    });

    test('never cuts the screen less than its other corners', () {
      // Arrange
      const screen = InsetScreen(bezel: 20, cornerCut: 4, child: Text('x'));

      // Act
      final cut = screen.screenCornerCut;

      // Assert
      expect(cut, 4);
    });

    testWidgets('keeps the child inside the frame', (tester) async {
      // Act
      await tester.pumpApp(
        const Center(
          child: SizedBox.square(
            dimension: 100,
            child: InsetScreen(bezel: 10, child: SizedBox.expand()),
          ),
        ),
      );

      // Assert
      expect(tester.getSize(find.byType(SizedBox).last), const Size.square(80));
    });
  });
}
