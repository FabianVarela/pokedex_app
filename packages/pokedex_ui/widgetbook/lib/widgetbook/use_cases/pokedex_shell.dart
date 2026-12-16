import 'package:pokedex_ui/pokedex_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'default', type: PokedexShell)
Widget pokedexShell(BuildContext context) {
  final isOn = context.knobs.boolean(label: 'isOn');

  return Align(
    alignment: .bottomCenter,
    child: PokedexShell(
      child: Row(
        children: <Widget>[
          Expanded(
            child: NavigationBar(
              destinations: const <Widget>[
                NavigationDestination(
                  icon: Icon(Icons.catching_pokemon),
                  label: 'Pokédex',
                ),
                NavigationDestination(
                  icon: Icon(Icons.favorite_border),
                  label: 'Favorites',
                ),
              ],
            ),
          ),
          Switch(value: isOn, onChanged: (_) {}),
          SizedBox(width: context.appSpacing.md),
        ],
      ),
    ),
  );
}
