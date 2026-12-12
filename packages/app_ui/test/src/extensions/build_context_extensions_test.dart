import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/helpers.dart';

void main() {
  group('AppThemeBuildContext', () {
    testWidgets('reads every extension of the theme', (tester) async {
      // Arrange
      late BuildContext captured;
      await tester.pumpApp(
        Builder(
          builder: (context) {
            captured = context;
            return const SizedBox();
          },
        ),
        theme: AppTheme.dark,
      );

      // Act
      final values = [
        captured.appColors,
        captured.typeColors,
        captured.appSpacing,
        captured.appRadius,
        captured.appShadows,
        captured.appTextStyles,
      ];

      // Assert
      expect(values.first, AppColors.dark);
      expect(values, everyElement(isNotNull));
    });
  });
}
