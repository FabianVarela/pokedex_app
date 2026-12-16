import 'package:duo_kit/duo_kit.dart';
import 'package:pokedex_app/app/responsive/foldable_device.dart';
import 'package:pokedex_app/app/widgets/pane_media_query.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The widths and heights where the layout of the app changes.
abstract final class AppBreakpoints {
  static const double tablet = 600;
  static const double large = 900;
  static const double extraLarge = 1200;
  static const double compactHeight = 480;
}

/// The size class of the space a widget has, read from its [MediaQuery]:
/// the window, or a pane inside a [PaneMediaQuery].
///
/// Widths leave out the side insets, so the strip that iPhone Duo keeps for
/// the system does not count as room for content.
extension ResponsiveContext on BuildContext {
  /// A phone, or any space too narrow or too short for a tablet layout.
  bool get isMobile => !isTablet;

  /// Room for a navigation rail and wider cards.
  bool get isTablet {
    return _geometry.availableWidth >= AppBreakpoints.tablet &&
        _geometry.size.height >= AppBreakpoints.compactHeight;
  }

  /// Room for a list beside its detail.
  bool get isLarge {
    return isTablet && _geometry.availableWidth >= AppBreakpoints.large;
  }

  /// Room for a wider list beside the detail.
  bool get isExtraLarge {
    return isLarge && _geometry.availableWidth >= AppBreakpoints.extraLarge;
  }

  /// A foldable, open or half open: the system reports a fold or a hinge,
  /// even when it lies flat and splits nothing.
  bool get isFoldable {
    return MediaQuery.displayFeaturesOf(this)
        .any((feature) => feature.type == .fold || feature.type == .hinge);
  }

  /// A foldable half open like a laptop, with the fold across the window.
  bool get isTabletop => _geometry.division?.axis == .horizontal;

  /// A strip on one side that the system keeps for itself, as on iPhone Duo.
  bool get hasSystemStrip {
    return _geometry.strip != null || _geometry.verticalBarEdge != .unspecified;
  }

  /// The outer display of a closed foldable: the one with a strip on iPhone
  /// Duo, or a phone sized display without the fold on an Android device
  /// with a hinge.
  ///
  /// The display is checked besides the window, as half of the inner display
  /// in split screen is as narrow as the cover.
  bool get isCover => isMobile && (hasSystemStrip || _isAndroidCover);

  bool get _isAndroidCover {
    if (!FoldableDevice.hasHingeOf(this) || isFoldable) return false;

    final display = View.of(this).display;
    final shortestSide = display.size.shortestSide / display.devicePixelRatio;

    return shortestSide < AppBreakpoints.tablet;
  }

  /// Room for the list and the detail side by side: a large window, or a
  /// tablet sized foldable, where each half of the device is a pane.
  bool get hasDetailPane {
    return isLarge || (isTablet && (isFoldable || hasSystemStrip));
  }

  FoldGeometry get _geometry => FoldGeometry.of(this);

  /// The [mobile] value on phones, the [tablet] one otherwise.
  T responsive<T>({required T mobile, required T tablet}) {
    return isMobile ? mobile : tablet;
  }
}
