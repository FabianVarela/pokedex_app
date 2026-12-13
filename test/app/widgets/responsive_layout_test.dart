import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/widgets/responsive_layout.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  Future<void> pumpLayout(WidgetTester tester, Size size) {
    return tester.pumpApp(
      ResponsiveLayout(
        mobile: (_) => const Text('mobile'),
        tablet: (_) => const Text('tablet'),
      ),
      size: size,
    );
  }

  group('ResponsiveLayout', () {
    testWidgets('builds the mobile layout on phones', (tester) async {
      // Act
      await pumpLayout(tester, const Size(412, 860));

      // Assert
      expect(find.text('mobile'), findsOneWidget);
    });

    testWidgets('builds the tablet layout otherwise', (tester) async {
      // Act
      await pumpLayout(tester, const Size(768, 1024));

      // Assert
      expect(find.text('tablet'), findsOneWidget);
    });
  });
}
