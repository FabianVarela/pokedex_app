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
extension ResponsiveContext on BuildContext {
  /// A phone, or any space too narrow or too short for a tablet layout.
  bool get isMobile => !isTablet;

  /// Room for a navigation rail and wider cards.
  bool get isTablet {
    final size = MediaQuery.sizeOf(this);
    return size.width >= AppBreakpoints.tablet &&
        size.height >= AppBreakpoints.compactHeight;
  }

  /// Room for a list beside its detail.
  bool get isLarge {
    return isTablet && MediaQuery.sizeOf(this).width >= AppBreakpoints.large;
  }

  /// Room for a wider list beside the detail.
  bool get isExtraLarge {
    return isLarge &&
        MediaQuery.sizeOf(this).width >= AppBreakpoints.extraLarge;
  }

  /// The [mobile] value on phones, the [tablet] one otherwise.
  T responsive<T>({required T mobile, required T tablet}) {
    return isMobile ? mobile : tablet;
  }
}
