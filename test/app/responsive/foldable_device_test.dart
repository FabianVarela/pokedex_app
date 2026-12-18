import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  late MockDeviceInfoPlugin deviceInfo;

  void declareFeatures(List<String> features) {
    final info = MockAndroidDeviceInfo();
    when(() => info.systemFeatures).thenReturn(features);
    when(() => deviceInfo.androidInfo).thenAnswer((_) async => info);
  }

  Future<void> pumpDevice(WidgetTester tester, {required bool hasHinge}) {
    return tester.pumpWidget(
      FoldableDevice(
        hasHinge: hasHinge,
        child: Builder(
          builder: (context) => Text(
            '${FoldableDevice.hasHingeOf(context)}',
            textDirection: .ltr,
          ),
        ),
      ),
    );
  }

  setUp(() => deviceInfo = MockDeviceInfoPlugin());

  group('FoldableDevice', () {
    testWidgets('finds the hinge among the features of Android', (
      tester,
    ) async {
      // Arrange
      declareFeatures(['android.hardware.camera', FoldableDevice.hingeFeature]);

      // Act
      final hasHinge = await FoldableDevice.readHinge(deviceInfo);

      // Assert
      expect(hasHinge, isTrue);
    });

    testWidgets('has no hinge on an Android phone', (tester) async {
      // Arrange
      declareFeatures(['android.hardware.camera']);

      // Act
      final hasHinge = await FoldableDevice.readHinge(deviceInfo);

      // Assert
      expect(hasHinge, isFalse);
    });

    testWidgets('has no hinge when Android fails to answer', (tester) async {
      // Arrange
      when(() => deviceInfo.androidInfo)
          .thenAnswer((_) async => throw PlatformException(code: 'error'));

      // Act
      final hasHinge = await FoldableDevice.readHinge(deviceInfo);

      // Assert
      expect(hasHinge, isFalse);
    });

    testWidgets(
      'does not ask other platforms',
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      (tester) async {
        // Act
        final hasHinge = await FoldableDevice.readHinge(deviceInfo);

        // Assert
        expect(hasHinge, isFalse);
        verifyNever(() => deviceInfo.androidInfo);
      },
    );

    testWidgets('tells the widgets below about the hinge', (tester) async {
      // Arrange
      await pumpDevice(tester, hasHinge: false);

      // Act
      await pumpDevice(tester, hasHinge: true);

      // Assert
      expect(find.text('true'), findsOneWidget);
    });

    testWidgets('has no hinge without a device above', (tester) async {
      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(
        FoldableDevice.hasHingeOf(tester.element(find.byType(SizedBox))),
        isFalse,
      );
    });
  });
}
