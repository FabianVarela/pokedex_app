import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: PokedexLid)
Widget pokedexLid(BuildContext context) {
  return Center(
    child: SizedBox(
      width: 320,
      height: 480,
      child: PokedexLid(
        lit: context.knobs.objectOrNull.dropdown(
          label: 'lit',
          options: PokedexLight.values,
          labelBuilder: (light) => light.name,
        ),
        isLensActive: context.knobs.boolean(label: 'isLensActive'),
      ),
    ),
  );
}
