import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

void main() {
  late BuildContext context;

  Future<void> pumpSize(WidgetTester tester, Size size) {
    return tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(size: size),
        child: Builder(
          builder: (builderContext) {
            context = builderContext;
            return const SizedBox();
          },
        ),
      ),
    );
  }

  group('ResponsiveContext', () {
    testWidgets('is mobile on a phone in portrait', (tester) async {
      // Act
      await pumpSize(tester, const Size(412, 860));

      // Assert
      expect(context.isMobile, isTrue);
      expect(context.isTablet, isFalse);
      expect(context.responsive(mobile: 'mobile', tablet: 'tablet'), 'mobile');
    });

    testWidgets('is mobile on a phone in landscape, too short for a tablet', (
      tester,
    ) async {
      // Act
      await pumpSize(tester, const Size(860, 412));

      // Assert
      expect(context.isMobile, isTrue);
    });

    testWidgets('is a tablet without room for two panes', (tester) async {
      // Act
      await pumpSize(tester, const Size(768, 1024));

      // Assert
      expect(context.isTablet, isTrue);
      expect(context.isLarge, isFalse);
      expect(context.responsive(mobile: 'mobile', tablet: 'tablet'), 'tablet');
    });

    testWidgets('is large from 900 wide', (tester) async {
      // Act
      await pumpSize(tester, const Size(1024, 768));

      // Assert
      expect(context.isLarge, isTrue);
      expect(context.isExtraLarge, isFalse);
    });

    testWidgets('is extra large from 1200 wide', (tester) async {
      // Act
      await pumpSize(tester, const Size(1280, 800));

      // Assert
      expect(context.isExtraLarge, isTrue);
    });
  });
}
