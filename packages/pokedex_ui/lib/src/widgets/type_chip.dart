import 'package:material_ui/material_ui.dart';
import 'package:pokedex_ui/src/extensions/build_context_extensions.dart';

/// A Pokémon type as a pill in its color, with readable text on top.
class TypeChip extends StatelessWidget {
  const new({required this.type, required this.label, super.key});

  /// The API name of the type, which picks the color.
  final String type;

  /// The name to show, already translated.
  final String label;

  @override
  Widget build(BuildContext context) {
    final typeColors = context.typeColors;
    final spacing = context.appSpacing;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: typeColors.of(type),
        borderRadius: .circular(context.appRadius.pill),
      ),
      child: Padding(
        padding: .symmetric(horizontal: spacing.sm, vertical: spacing.xxs),
        child: Text(
          label,
          style: context.appTextStyles.label.copyWith(
            color: typeColors.onColorOf(type),
          ),
        ),
      ),
    );
  }
}
