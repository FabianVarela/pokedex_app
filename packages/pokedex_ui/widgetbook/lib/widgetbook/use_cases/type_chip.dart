import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'all types', type: TypeChip)
Widget allTypeChips(BuildContext context) {
  return Center(
    child: Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        for (final type in TypeColorTokens.byType.keys)
          TypeChip(type: type, label: PokedexFormat.name(type)),
        const TypeChip(type: 'shadow', label: 'Unknown'),
      ],
    ),
  );
}
