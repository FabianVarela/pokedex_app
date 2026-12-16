import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Tells the widgets below whether the device has a hinge.
///
/// Android reports a fold only in the windows it crosses, so on the cover
/// display of a closed foldable nothing else tells it from a phone.
class const FoldableDevice({
  required final bool hasHinge,
  required super.child,
  super.key,
}) extends InheritedWidget {
  /// The feature Android declares on devices with a hinge, from Android 11.
  static const hingeFeature = 'android.hardware.sensor.hinge_angle';

  /// Whether the nearest [FoldableDevice] has a hinge; false without one.
  static bool hasHingeOf(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<FoldableDevice>()
            ?.hasHinge ??
        false;
  }

  /// Reads from [deviceInfo] whether an Android device has a hinge; false on
  /// other platforms, and when Android fails to answer.
  static Future<bool> readHinge(DeviceInfoPlugin deviceInfo) async {
    if (kIsWeb || defaultTargetPlatform != .android) return false;

    try {
      final info = await deviceInfo.androidInfo;
      return info.systemFeatures.contains(hingeFeature);
    } on PlatformException {
      return false;
    }
  }

  @override
  bool updateShouldNotify(FoldableDevice oldWidget) {
    return hasHinge != oldWidget.hasHinge;
  }
}
