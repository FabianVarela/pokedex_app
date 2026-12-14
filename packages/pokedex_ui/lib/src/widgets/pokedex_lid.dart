import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';
import 'package:pokedex_ui/src/widgets/pokedex_lens.dart';
import 'package:pokedex_ui/src/widgets/status_lights.dart';

/// The closed Pokédex: the lens and the lights above the curved edge of
/// the lid, the yellow catch on its side and the slot at its foot.
///
/// It fills the space it gets, so it needs bounded constraints, and sizes
/// its parts by the shorter side. It is decorative and hidden from screen
/// readers.
class PokedexLid extends StatelessWidget {
  const new({this.lit, this.isLensActive = false, super.key});

  /// The light that is on, or null for all off.
  final PokedexLight? lit;

  /// Whether the lens glows.
  final bool isLensActive;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (_, constraints) {
          final unit = constraints.biggest.shortestSide;
          final lensSize = unit * 0.22;
          final margin = lensSize / 4;

          return CustomPaint(
            painter: PokedexLidPainter(
              shell: context.appDevice.shell,
              edge: context.appDevice.shellEdge,
              catchColor: context.appDevice.lightYellow,
              bandHeight: lensSize + margin * 2,
              unit: unit,
            ),
            child: SizedBox.expand(
              child: Padding(
                padding: .all(margin),
                child: Align(
                  alignment: .topLeft,
                  child: Row(
                    mainAxisSize: .min,
                    crossAxisAlignment: .start,
                    spacing: margin,
                    children: <Widget>[
                      PokedexLens(size: lensSize, isActive: isLensActive),
                      StatusLights(lit: lit, size: lensSize / 6),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Paints the lid of a [PokedexLid]: the [shell], with [edge] lines for the
/// border, the curved top edge and the slot, and the catch in [catchColor].
///
/// The top edge runs [bandHeight] from the top below the lens and rises
/// past it; the other parts are sized by [unit].
class PokedexLidPainter extends CustomPainter {
  const new({
    required this.shell,
    required this.edge,
    required this.catchColor,
    required this.bandHeight,
    required this.unit,
  });

  final Color shell;
  final Color edge;
  final Color catchColor;
  final double bandHeight;
  final double unit;

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = edge
      ..style = .stroke
      ..strokeWidth = 2;
    final rise = bandHeight / 2;

    final topEdge = Path()
      ..moveTo(0, bandHeight)
      ..lineTo(size.width * 0.4, bandHeight)
      ..cubicTo(
        size.width * 0.5,
        bandHeight,
        size.width * 0.5,
        bandHeight - rise,
        size.width * 0.6,
        bandHeight - rise,
      )
      ..lineTo(size.width, bandHeight - rise);

    final catchSize = unit * 0.05;
    final catchShape = Path()
      ..moveTo(catchSize, size.height / 2 - catchSize)
      ..lineTo(catchSize * 2.2, size.height / 2)
      ..lineTo(catchSize, size.height / 2 + catchSize)
      ..close();

    final slot = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height - unit * 0.12),
        width: size.width * 0.4,
        height: unit * 0.025,
      ),
      Radius.circular(unit * 0.0125),
    );

    canvas
      ..drawRect(Offset.zero & size, Paint()..color = shell)
      ..drawRect((Offset.zero & size).deflate(1), line)
      ..drawPath(topEdge, line)
      ..drawPath(catchShape, Paint()..color = catchColor)
      ..drawPath(catchShape, line)
      ..drawRRect(slot, line);
  }

  @override
  bool shouldRepaint(PokedexLidPainter oldDelegate) {
    return oldDelegate.shell != shell ||
        oldDelegate.edge != edge ||
        oldDelegate.catchColor != catchColor ||
        oldDelegate.bandHeight != bandHeight ||
        oldDelegate.unit != unit;
  }
}
