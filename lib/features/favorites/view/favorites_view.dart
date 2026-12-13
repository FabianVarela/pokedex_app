import 'package:pokedex_app/app/widgets/language_menu_button.dart';
import 'package:pokedex_app/app/widgets/theme_toggle_button.dart';
import 'package:pokedex_app/features/favorites/view/widgets/favorites_content.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// The favorites tab: the Pokémon the user keeps, stored on the device.
class FavoritesView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.navigationFavorites),
        actions: const [LanguageMenuButton(), ThemeToggleButton()],
      ),
      body: const SafeArea(top: false, child: FavoritesContent()),
    );
  }
}
