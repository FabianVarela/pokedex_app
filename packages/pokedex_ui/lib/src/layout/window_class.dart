import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/tokens/breakpoint_tokens.dart';

/// The width class of a window or pane, from the window size classes of
/// Material 3.
enum WindowClass {
  /// Phones in portrait: under 600.
  compact,

  /// Phones in landscape, small tablets and unfolded foldables: under 840.
  medium,

  /// Tablets and small desktop windows: under 1200.
  expanded,

  /// Desktop windows.
  large;

  /// The class of a window or pane [width] wide.
  factory fromWidth(double width) {
    return switch (width) {
      < BreakpointTokens.medium => compact,
      < BreakpointTokens.expanded => medium,
      < BreakpointTokens.large => expanded,
      _ => large,
    };
  }

  /// Whether a list and its detail fit side by side.
  bool get fitsTwoPanes => index >= expanded.index;
}

/// The [WindowClass] of the whole window.
extension WindowClassBuildContext on BuildContext {
  WindowClass get windowClass {
    return WindowClass.fromWidth(MediaQuery.sizeOf(this).width);
  }
}
