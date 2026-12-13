import 'package:material_ui/material_ui.dart';

/// The outline of a Poké Ball, for the logo, placeholders and watermarks.
///
/// It is decorative and hidden from screen readers.
class PokeballIcon extends StatelessWidget {
  const new({this.size = 24, this.color, super.key});

  final double size;

  /// Defaults to the color of the [IconTheme].
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: PokeballPainter(
          color: color ?? IconTheme.of(context).color ?? Colors.black,
        ),
      ),
    );
  }
}

/// Paints the outline of a Poké Ball in [color].
class PokeballPainter extends CustomPainter {
  new({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.shortestSide * 0.08;
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - stroke / 2;
    final innerRadius = size.shortestSide * 0.16;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    canvas
      ..drawCircle(center, radius, paint)
      ..drawCircle(center, innerRadius, paint)
      ..drawLine(
        Offset(center.dx - radius, center.dy),
        Offset(center.dx - innerRadius, center.dy),
        paint,
      )
      ..drawLine(
        Offset(center.dx + innerRadius, center.dy),
        Offset(center.dx + radius, center.dy),
        paint,
      );
  }

  @override
  bool shouldRepaint(PokeballPainter oldDelegate) => oldDelegate.color != color;
}
