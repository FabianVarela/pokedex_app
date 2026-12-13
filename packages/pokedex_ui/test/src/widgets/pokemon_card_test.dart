import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  Future<void> pumpCard(
    WidgetTester tester, {
    VoidCallback? onTap,
    bool isSelected = false,
    bool isFavorite = false,
  }) {
    return tester.pumpApp(
      Center(
        child: SizedBox(
          width: 120,
          height: 140,
          child: PokemonCard(
            id: 122,
            name: 'mr-mime',
            image: const SizedBox(key: Key('image')),
            onTap: onTap,
            isSelected: isSelected,
            isFavorite: isFavorite,
          ),
        ),
      ),
    );
  }

  BoxDecoration findDecoration(WidgetTester tester) {
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    return container.decoration! as BoxDecoration;
  }

  group('PokemonCard', () {
    testWidgets('shows the number, the image and the name', (tester) async {
      // Act
      await pumpCard(tester);

      // Assert
      expect(find.text('#122'), findsOneWidget);
      expect(find.text('Mr Mime'), findsOneWidget);
      expect(find.byKey(const Key('image')), findsOneWidget);
      expect(find.byKey(const Key('pokemonCard_favorite')), findsNothing);
    });

    testWidgets('calls onTap when tapped', (tester) async {
      // Arrange
      var taps = 0;
      await pumpCard(tester, onTap: () => taps++);

      // Act
      await tester.tap(find.byType(PokemonCard));

      // Assert
      expect(taps, 1);
    });

    testWidgets('shows a heart when it is a favorite', (tester) async {
      // Act
      await pumpCard(tester, isFavorite: true);

      // Assert
      expect(find.byKey(const Key('pokemonCard_favorite')), findsOneWidget);
    });

    testWidgets('has a brand border only when selected', (tester) async {
      // Arrange
      await pumpCard(tester);
      final unselected = findDecoration(tester).border! as Border;

      // Act
      await pumpCard(tester, isSelected: true);
      await tester.pumpAndSettle();

      // Assert
      expect(unselected.top.color, Colors.transparent);
      expect(
        (findDecoration(tester).border! as Border).top.color,
        AppColors.light.brand,
      );
    });

    testWidgets('raises under the pointer and lowers when it leaves', (
      tester,
    ) async {
      // Arrange
      await pumpCard(tester, onTap: () {});
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer(location: Offset.zero);

      // Act
      await mouse.moveTo(tester.getCenter(find.byType(PokemonCard)));
      await tester.pumpAndSettle();
      final raised = findDecoration(tester).boxShadow;
      await mouse.moveTo(Offset.zero);
      await tester.pumpAndSettle();

      // Assert
      expect(raised, AppShadows.light.cardRaised);
      expect(findDecoration(tester).boxShadow, AppShadows.light.card);
    });

    testWidgets('reads as one button with its name and number', (tester) async {
      // Act
      await pumpCard(tester, onTap: () {});

      // Assert
      expect(find.bySemanticsLabel('Mr Mime #122'), findsOneWidget);
    });
  });
}
