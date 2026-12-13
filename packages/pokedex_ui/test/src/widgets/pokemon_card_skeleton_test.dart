import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  double findOpacity(WidgetTester tester) {
    return tester
        .widget<FadeTransition>(
          find.descendant(
            of: find.byType(PokemonCardSkeleton),
            matching: find.byType(FadeTransition),
          ),
        )
        .opacity
        .value;
  }

  group('PokemonCardSkeleton', () {
    testWidgets('pulses while it is shown', (tester) async {
      // Arrange
      await tester.pumpApp(const PokemonCardSkeleton());
      final start = findOpacity(tester);

      // Act
      await tester.pump(MotionTokens.long);

      // Assert
      expect(findOpacity(tester), isNot(start));
    });

    testWidgets('stays still when animations are disabled', (tester) async {
      // Arrange
      await tester.pumpApp(
        const PokemonCardSkeleton(),
        disableAnimations: true,
      );

      // Act
      await tester.pump(MotionTokens.long);

      // Assert
      expect(findOpacity(tester), 1);
    });
  });
}
