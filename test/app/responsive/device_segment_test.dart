import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/responsive/responsive.dart';

void main() {
  group('DeviceSegment', () {
    test('tells the segment of each platform on the web and natively', () {
      // Act
      final web = {
        for (final platform in TargetPlatform.values)
          platform: DeviceSegment.of(platform, isWeb: true),
      };
      final native = {
        for (final platform in TargetPlatform.values)
          platform: DeviceSegment.of(platform, isWeb: false),
      };

      // Assert
      expect(web[TargetPlatform.android], DeviceSegment.mobileWeb);
      expect(web[TargetPlatform.macOS], DeviceSegment.desktopWeb);
      expect(native[TargetPlatform.iOS], DeviceSegment.mobile);
      expect(native[TargetPlatform.windows], DeviceSegment.desktop);
    });

    test('uses the mouse only on desktops', () {
      // Act
      final withMouse = [
        for (final segment in DeviceSegment.values)
          if (segment.usesMouse) segment,
      ];

      // Assert
      expect(withMouse, [DeviceSegment.desktopWeb, DeviceSegment.desktop]);
    });

    test('reads the current platform', () {
      // Arrange
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      // Act
      final segment = currentDevice;

      // Assert
      expect(segment, DeviceSegment.desktop);
    });
  });
}
