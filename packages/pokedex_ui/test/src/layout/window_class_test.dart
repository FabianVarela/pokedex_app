import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  group('WindowClass.fromWidth', () {
    final expectations = {
      0.0: WindowClass.compact,
      599.0: WindowClass.compact,
      600.0: WindowClass.medium,
      839.0: WindowClass.medium,
      840.0: WindowClass.expanded,
      1199.0: WindowClass.expanded,
      1200.0: WindowClass.large,
    };

    for (final MapEntry(key: width, value: windowClass)
        in expectations.entries) {
      test('is $windowClass at $width', () {
        // Act
        final result = WindowClass.fromWidth(width);

        // Assert
        expect(result, windowClass);
      });
    }
  });

  group('fitsTwoPanes', () {
    test('is true from expanded up', () {
      // Act
      final fits = [for (final value in WindowClass.values) value.fitsTwoPanes];

      // Assert
      expect(fits, [false, false, true, true]);
    });
  });

  group('WindowClassBuildContext', () {
    testWidgets('reads the class of the window', (tester) async {
      // Arrange
      tester.view.physicalSize = const Size(1000, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      late WindowClass result;

      // Act
      await tester.pumpApp(
        Builder(
          builder: (context) {
            result = context.windowClass;
            return const SizedBox();
          },
        ),
      );

      // Assert
      expect(result, WindowClass.expanded);
    });
  });
}
