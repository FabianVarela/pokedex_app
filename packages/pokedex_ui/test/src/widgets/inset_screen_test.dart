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
