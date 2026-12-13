import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: PokeballIcon)
Widget pokeballIcon(BuildContext context) {
  return Center(
    child: PokeballIcon(
      size: context.knobs.double.slider(
        label: 'size',
        initialValue: 96,
        min: 16,
        max: 256,
      ),
      color: context.appColors.brand,
    ),
  );
}
