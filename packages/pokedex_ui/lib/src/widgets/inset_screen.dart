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

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: context.appDevice.bezel,
        shape: BeveledRectangleBorder(
          borderRadius: .only(
            topLeft: const .circular(_cornerRadius),
            topRight: const .circular(_cornerRadius),
            bottomRight: const .circular(_cornerRadius),
            bottomLeft: .circular(cornerCut),
          ),
        ),
      ),
      child: Padding(
        padding: .all(bezel),
        child: ClipRRect(
          borderRadius: .circular(_cornerRadius),
          child: DecoratedBox(
            position: .foreground,
            decoration: BoxDecoration(
              borderRadius: .circular(_cornerRadius),
              border: .all(color: context.appDevice.screenBorder, width: 2),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
