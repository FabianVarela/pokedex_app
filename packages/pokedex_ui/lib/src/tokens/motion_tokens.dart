import 'package:material_ui/material_ui.dart';

/// Durations and curves of the animations.
abstract final class MotionTokens {
  static const short = Duration(milliseconds: 150);
  static const medium = Duration(milliseconds: 300);
  static const long = Duration(milliseconds: 600);
  static const standard = Curves.easeOutCubic;
}
