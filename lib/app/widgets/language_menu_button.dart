import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/app/cubit/language/language_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

/// Lets the user pick the language of the app, or follow the system.
///
/// Each language is named in itself, so it can be found from any language.
class LanguageMenuButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<LanguageCubit>().state;

    return PopupMenuButton<AppLanguage>(
      tooltip: context.l10n.languageTooltip,
      icon: const Icon(Icons.translate),
      initialValue: selected,
      onSelected: context.read<LanguageCubit>().select,
      itemBuilder: (context) => [
        for (final language in AppLanguage.values)
          CheckedPopupMenuItem(
            value: language,
            checked: language == selected,
            child: Text(switch (language) {
              .system => context.l10n.languageSystem,
              .english => context.l10n.languageEnglish,
              .spanish => context.l10n.languageSpanish,
            }),
          ),
      ],
    );
  }
}
