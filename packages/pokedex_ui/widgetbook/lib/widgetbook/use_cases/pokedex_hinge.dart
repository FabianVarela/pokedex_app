import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: PokedexHinge)
Widget pokedexHinge(BuildContext context) {
  return ColoredBox(
    color: context.appDevice.shell,
    child: Center(
      child: PokedexHinge(
        width: context.knobs.double.slider(
          label: 'width',
          initialValue: 16,
          min: 4,
          max: 48,
        ),
      ),
    ),
  );
}
