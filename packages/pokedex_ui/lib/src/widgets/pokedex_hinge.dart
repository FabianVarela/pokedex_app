import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';

/// The hinge between the two halves of the Pokédex, a shaded cylinder in
/// the color of the shell.
class PokedexHinge extends StatelessWidget {
  const new({this.width = 16, super.key});

  final double width;

  @override
  Widget build(BuildContext context) {
    final device = context.appDevice;

    return ExcludeSemantics(
      child: SizedBox(
        width: width,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [device.shellEdge, device.shell, device.shellEdge],
            ),
          ),
        ),
      ),
    );
  }
}
