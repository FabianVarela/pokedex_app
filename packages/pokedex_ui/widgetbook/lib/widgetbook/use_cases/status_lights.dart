import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: StatusLights)
Widget statusLights(BuildContext context) {
  return ColoredBox(
    color: context.appDevice.shell,
    child: Center(
      child: StatusLights(
        lit: context.knobs.objectOrNull.dropdown(
          label: 'lit',
          options: PokedexLight.values,
          labelBuilder: (light) => light.name,
        ),
        size: context.knobs.double.slider(
          label: 'size',
          initialValue: 16,
          min: 8,
          max: 48,
        ),
      ),
    ),
  );
}
