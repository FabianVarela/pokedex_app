import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:duo_kit/duo_kit.dart';
import 'package:duo_kit/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

void main() {
  late BuildContext context;

  Future<void> pumpData(
    WidgetTester tester,
    MediaQueryData data, {
    FoldVerticalBarEdge verticalBarEdge = .unspecified,
    bool hasHinge = false,
  }) {
    return tester.pumpWidget(
      FoldableDevice(
        hasHinge: hasHinge,
        child: FoldBridgeScope(
          verticalBarEdge: verticalBarEdge,
          child: MediaQuery(
            data: data,
            child: Builder(
              builder: (builderContext) {
                context = builderContext;
                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    );
  }

  void setDisplay(WidgetTester tester, Size size) {
    tester.view.display
      ..size = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.display.reset);
  }

  Future<void> pumpSize(WidgetTester tester, Size size) {
    return pumpData(tester, MediaQueryData(size: size));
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

    testWidgets('leaves the side insets out of the width', (tester) async {
      // Act
      await pumpData(
        tester,
        const MediaQueryData(
          size: Size(640, 800),
          padding: EdgeInsets.only(right: 84),
          viewPadding: EdgeInsets.only(right: 84),
        ),
      );

      // Assert
      expect(context.isMobile, isTrue);
    });

    testWidgets('has no fold nor detail pane on a tablet', (tester) async {
      // Act
      await pumpSize(tester, const Size(768, 1024));

      // Assert
      expect(context.isFoldable, isFalse);
      expect(context.isTabletop, isFalse);
      expect(context.hasSystemStrip, isFalse);
      expect(context.hasDetailPane, isFalse);
    });

    testWidgets('has a detail pane on large windows', (tester) async {
      // Act
      await pumpSize(tester, const Size(1024, 768));

      // Assert
      expect(context.hasDetailPane, isTrue);
    });

    testWidgets('splits a foldable half open like a book', (tester) async {
      // Act
      await pumpData(tester, FoldTestPose.duoHalfOpenedLandscape.data);

      // Assert
      expect(context.isFoldable, isTrue);
      expect(context.isTabletop, isFalse);
      expect(context.hasDetailPane, isTrue);
    });

    testWidgets('splits a foldable half open like a laptop', (tester) async {
      // Act
      await pumpData(tester, FoldTestPose.duoHalfOpenedPortrait.data);

      // Assert
      expect(context.isTabletop, isTrue);
      expect(context.hasDetailPane, isTrue);
    });

    testWidgets('has a detail pane on a foldable lying flat', (tester) async {
      // Act
      await pumpData(
        tester,
        const MediaQueryData(
          size: Size(840, 900),
          displayFeatures: [
            DisplayFeature(
              bounds: Rect.fromLTWH(420, 0, 0, 900),
              type: DisplayFeatureType.fold,
              state: DisplayFeatureState.postureFlat,
            ),
          ],
        ),
      );

      // Assert
      expect(context.isFoldable, isTrue);
      expect(context.isLarge, isFalse);
      expect(context.hasDetailPane, isTrue);
    });

    testWidgets('has no detail pane on a phone sized foldable', (tester) async {
      // Act
      await pumpData(tester, FoldTestPose.duoCover.data);

      // Assert
      expect(context.isMobile, isTrue);
      expect(context.hasDetailPane, isFalse);
    });

    testWidgets(
      'finds the strip of the system on iOS',
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      (tester) async {
        // Act
        await pumpData(tester, FoldTestPose.duoInnerLandscape.data);

        // Assert
        expect(context.hasSystemStrip, isTrue);
        expect(context.isLarge, isFalse);
        expect(context.hasDetailPane, isTrue);
      },
    );

    testWidgets('finds the vertical bar the bridge reports', (tester) async {
      // Act
      await pumpData(
        tester,
        FoldTestPose.duoInnerSplitViewLeft.data,
        verticalBarEdge: .leading,
      );

      // Assert
      expect(context.hasSystemStrip, isTrue);
      expect(context.isMobile, isTrue);
    });

    testWidgets('finds the cover of an Android device with a hinge', (
      tester,
    ) async {
      // Arrange
      setDisplay(tester, const Size(443, 970));

      // Act
      await pumpData(
        tester,
        const MediaQueryData(size: Size(443, 970)),
        hasHinge: true,
      );

      // Assert
      expect(context.isCover, isTrue);
    });

    testWidgets('has no cover on a phone without a hinge', (tester) async {
      // Arrange
      setDisplay(tester, const Size(443, 970));

      // Act
      await pumpSize(tester, const Size(443, 970));

      // Assert
      expect(context.isCover, isFalse);
    });

    testWidgets('has no cover in split screen on the inner display', (
      tester,
    ) async {
      // Arrange
      setDisplay(tester, const Size(852, 883));

      // Act
      await pumpData(
        tester,
        const MediaQueryData(size: Size(420, 883)),
        hasHinge: true,
      );

      // Assert
      expect(context.isCover, isFalse);
    });

    testWidgets('has no cover on an open flip phone', (tester) async {
      // Arrange
      setDisplay(tester, const Size(412, 1004));

      // Act
      await pumpData(
        tester,
        const MediaQueryData(
          size: Size(412, 1004),
          displayFeatures: [
            DisplayFeature(
              bounds: Rect.fromLTWH(0, 502, 412, 0),
              type: DisplayFeatureType.fold,
              state: DisplayFeatureState.postureFlat,
            ),
          ],
        ),
        hasHinge: true,
      );

      // Assert
      expect(context.isCover, isFalse);
    });
  });
}
