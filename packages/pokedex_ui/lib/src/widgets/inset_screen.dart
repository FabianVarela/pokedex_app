import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';

/// A screen of the Pokédex: [child] inside a light frame with its bottom
/// left corner cut, set into the shell.
class InsetScreen extends StatelessWidget {
  const new({
    required this.child,
    this.bezel = 8,
    this.cornerCut = 24,
    super.key,
  });

  final Widget child;

  /// The width of the frame around [child].
  final double bezel;

  /// How far the bottom left corner of the frame is cut.
  final double cornerCut;

  static const _cornerRadius = 4.0;

  /// The cut of the screen inside the frame, parallel to the cut of the
  /// frame, so the frame keeps its width along the diagonal too.
  double get screenCornerCut {
    return math.max(cornerCut - bezel * (2 - math.sqrt2), _cornerRadius);
  }

  @override
  Widget build(BuildContext context) {
    final screenShape = _shape(screenCornerCut);

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: context.appDevice.bezel,
        shape: _shape(cornerCut),
      ),
      child: Padding(
        padding: .all(bezel),
        child: ClipPath(
          clipper: ShapeBorderClipper(shape: screenShape),
          child: DecoratedBox(
            position: .foreground,
            decoration: ShapeDecoration(
              shape: screenShape.copyWith(
                side: BorderSide(
                  color: context.appDevice.screenBorder,
                  width: 2,
                ),
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }

  BeveledRectangleBorder _shape(double cut) {
    return BeveledRectangleBorder(
      borderRadius: .only(
        topLeft: const .circular(_cornerRadius),
        topRight: const .circular(_cornerRadius),
        bottomRight: const .circular(_cornerRadius),
        bottomLeft: .circular(cut),
      ),
    );
  }
}
