import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: PokedexSearchField)
Widget searchField(BuildContext context) {
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: PokedexSearchField(
        controller: TextEditingController(),
        hintText: 'Search',
        clearTooltip: 'Clear',
      ),
    ),
  );
}
