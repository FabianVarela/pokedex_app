import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  List<BoxDecoration> findLights(WidgetTester tester) {
    return tester
        .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
        .map((light) => light.decoration! as BoxDecoration)
        .toList();
  }

  group('StatusLights', () {
    testWidgets('turns on only the lit light', (tester) async {
      // Act
      await tester.pumpApp(const StatusLights(lit: .yellow));

      // Assert
      final [red, yellow, green] = findLights(tester);
      expect(yellow.color, AppDevice.light.lightYellow);
      expect(yellow.boxShadow, isNotEmpty);
      expect(red.color, isNot(AppDevice.light.lightRed));
      expect(red.boxShadow, isEmpty);
      expect(green.color, isNot(AppDevice.light.lightGreen));
    });

    testWidgets('dims every light when none is lit', (tester) async {
      // Act
      await tester.pumpApp(const StatusLights(size: 20));

      // Assert
      final lights = findLights(tester);
      expect(lights.map((light) => light.boxShadow), everyElement(isEmpty));
      expect(
        tester.getSize(find.byType(AnimatedContainer).first),
        const Size.square(20),
      );
    });

    testWidgets('keeps the color of the lights that are off', (tester) async {
      // Act
      await tester.pumpApp(const StatusLights());

      // Assert
      final [red, yellow, green] = findLights(tester);
      expect(red.color!.r, greaterThan(red.color!.g));
      expect(yellow.color!.g, greaterThan(yellow.color!.b));
      expect(green.color!.g, greaterThan(green.color!.r));
      expect(red.color, isNot(AppDevice.light.lightRed));
    });

    testWidgets('turns on the red and the green lights', (tester) async {
      // Arrange
      await tester.pumpApp(const StatusLights(lit: .red));
      final red = findLights(tester).first;

      // Act
      await tester.pumpApp(const StatusLights(lit: .green));
      await tester.pumpAndSettle();

      // Assert
      expect(red.color, AppDevice.light.lightRed);
      expect(findLights(tester).last.color, AppDevice.light.lightGreen);
    });
  });
}
