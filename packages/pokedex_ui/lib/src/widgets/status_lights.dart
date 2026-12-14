import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';
import 'package:pokedex_ui/src/tokens/motion_tokens.dart';

/// The lights beside the lens of the Pokédex.
enum PokedexLight { red, yellow, green }

/// The red, yellow and green lights of the Pokédex, with [lit] on and the
/// others dimmed.
///
/// The app gives each light a meaning, so the same state must be told some
/// other way too: the lights are hidden from screen readers.
class StatusLights extends StatelessWidget {
  const new({this.lit, this.size = 12, super.key});

  /// The light that is on, or null for all off.
  final PokedexLight? lit;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Row(
        mainAxisSize: .min,
        spacing: size / 2,
        children: <Widget>[
          for (final light in PokedexLight.values)
            _Light(
              color: switch (light) {
                .red => context.appDevice.lightRed,
                .yellow => context.appDevice.lightYellow,
                .green => context.appDevice.lightGreen,
              },
              edge: context.appDevice.shellEdge,
              isOn: light == lit,
              size: size,
            ),
        ],
      ),
    );
  }
}

class _Light extends StatelessWidget {
  const new({
    required this.color,
    required this.edge,
    required this.isOn,
    required this.size,
  });

  final Color color;
  final Color edge;
  final bool isOn;
  final double size;

  static const _offShade = 0.3;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: MotionTokens.short,
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: .circle,
        border: .all(color: edge),
        color: isOn ? color : Color.lerp(color, edge, _offShade),
        boxShadow: <BoxShadow>[
          if (isOn)
            BoxShadow(color: color.withValues(alpha: .8), blurRadius: size),
        ],
      ),
    );
  }
}
