import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: PokedexLens)
Widget pokedexLens(BuildContext context) {
  return ColoredBox(
    color: context.appDevice.shell,
    child: Center(
      child: PokedexLens(
        size: context.knobs.double.slider(
          label: 'size',
          initialValue: 96,
          min: 24,
          max: 256,
        ),
        isActive: context.knobs.boolean(label: 'active'),
      ),
    ),
  );
}
