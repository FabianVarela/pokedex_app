import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: InsetScreen)
Widget insetScreen(BuildContext context) {
  return ColoredBox(
    color: context.appDevice.shell,
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: InsetScreen(
        bezel: context.knobs.double.slider(
          label: 'bezel',
          initialValue: 8,
          max: 32,
        ),
        cornerCut: context.knobs.double.slider(
          label: 'corner cut',
          initialValue: 24,
          max: 64,
        ),
        child: ColoredBox(
          color: context.appColors.surface,
          child: const Center(child: PokeballIcon(size: 64)),
        ),
      ),
    ),
  );
}
