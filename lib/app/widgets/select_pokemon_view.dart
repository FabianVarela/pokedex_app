import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The detail pane before a Pokémon is picked from the list.
class SelectPokemonView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MessageView(
        title: context.l10n.selectPokemonTitle,
        message: context.l10n.selectPokemonMessage,
      ),
    );
  }
}
