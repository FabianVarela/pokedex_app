import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';
import 'package:pokedex_ui/src/tokens/motion_tokens.dart';

/// The big lens of the Pokédex, which glows while [isActive], as while it
/// speaks.
///
/// The glow pulses unless the platform asks to reduce motion; then it stays
/// lit. It is decorative and hidden from screen readers.
class PokedexLens extends StatefulWidget {
  const new({this.size = 48, this.isActive = false, super.key});

  final double size;
  final bool isActive;

  @override
  State<PokedexLens> createState() => _PokedexLensState();
}

class _PokedexLensState extends State<PokedexLens>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glow = AnimationController(
    vsync: this,
    duration: MotionTokens.long,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncGlow();
  }

  @override
  void didUpdateWidget(PokedexLens oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive != widget.isActive) _syncGlow();
  }

  @override
  void dispose() {
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _glow,
        builder: (_, _) => CustomPaint(
          size: .square(widget.size),
          painter: PokedexLensPainter(
            lens: context.appDevice.lens,
            lensShade: context.appDevice.lensShade,
            ring: context.appDevice.lensRing,
            glowColor: context.appDevice.lensGlow,
            glow: _glow.value,
          ),
        ),
      ),
    );
  }

  void _syncGlow() {
    final pulses = widget.isActive && !MediaQuery.disableAnimationsOf(context);
    if (pulses) {
      if (!_glow.isAnimating) _glow.repeat(reverse: true);
      return;
    }

    _glow
      ..stop()
      ..value = widget.isActive ? 1 : 0;
  }
}

/// Paints a lens in its ring, lit as much as [glow], from 0 to 1: the whole
/// lens brightens towards [glowColor] and a halo spreads past the ring.
class PokedexLensPainter extends CustomPainter {
  new({
    required this.lens,
    required this.lensShade,
    required this.ring,
    required this.glowColor,
    required this.glow,
  });

  final Color lens;
  final Color lensShade;
  final Color ring;
  final Color glowColor;
  final double glow;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;

    final lensRadius = radius * 0.78;
    final lensRect = Rect.fromCircle(center: center, radius: lensRadius);

    if (glow > 0) {
      canvas.drawCircle(
        center,
        radius * 1.3,
        Paint()
          ..color = glowColor.withValues(alpha: glow)
          ..maskFilter = MaskFilter.blur(.normal, radius * 0.6),
      );
    }

    canvas
      ..drawCircle(center, radius, Paint()..color = ring)
      ..drawCircle(
        center,
        lensRadius,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.35, -0.35),
            colors: [
              Color.lerp(lens, glowColor, glow)!,
              Color.lerp(lens, glowColor, glow * 0.8)!,
              Color.lerp(lensShade, lens, glow)!,
            ],
            stops: const [0, 0.45, 1],
          ).createShader(lensRect),
      )
      ..drawCircle(
        center.translate(-lensRadius * 0.38, -lensRadius * 0.38),
        lensRadius * 0.2,
        Paint()..color = Colors.white.withValues(alpha: 0.7),
      );
  }

  @override
  bool shouldRepaint(PokedexLensPainter oldDelegate) {
    return oldDelegate.glow != glow ||
        oldDelegate.lens != lens ||
        oldDelegate.lensShade != lensShade ||
        oldDelegate.ring != ring ||
        oldDelegate.glowColor != glowColor;
  }
}
