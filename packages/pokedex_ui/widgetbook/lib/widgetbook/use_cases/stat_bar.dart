import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: StatBar)
Widget statBar(BuildContext context) {
  final type = context.knobs.object.dropdown(
    label: 'type',
    options: TypeColorTokens.byType.keys.toList(),
    initialOption: 'electric',
  );

  return Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: StatBar(
        label: 'HP',
        value: context.knobs.int.slider(
          label: 'value',
          initialValue: 35,
          max: 255,
        ),
        color: context.typeColors.of(type),
      ),
    ),
  );
}
