import 'package:flutter/foundation.dart';

/// Where the app runs, which decides how the user points: with a finger or
/// with a mouse.
enum DeviceSegment {
  mobileWeb,
  desktopWeb,
  mobile,
  desktop;

  /// The segment of a [platform], on the web or not.
  factory of(TargetPlatform platform, {required bool isWeb}) {
    return switch (platform) {
      .android || .iOS || .fuchsia when isWeb => mobileWeb,
      .windows || .linux || .macOS when isWeb => desktopWeb,
      .android || .iOS || .fuchsia => mobile,
      .windows || .linux || .macOS => desktop,
    };
  }

  /// Whether the usual pointer is a mouse, which cannot pull a scroll view,
  /// so gestures such as pull to refresh are out of reach.
  bool get usesMouse => this == desktopWeb || this == desktop;
}

/// The segment the app runs on.
DeviceSegment get currentDevice {
  return DeviceSegment.of(defaultTargetPlatform, isWeb: kIsWeb);
}
