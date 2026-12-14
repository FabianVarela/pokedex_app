import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_storage/pokedex_storage.dart';

/// The language of the texts when there are none in the one asked for.
const fallbackLanguageCode = 'en';

/// Builds the entry of a stored species in one language.
extension StoredSpeciesMapper on StoredSpecies {
  /// Uses [languageCode] when the species has a description in it, or
  /// English otherwise, so the name, the category and the description are
  /// never in two languages. [pokemonName] is the name when the species has
  /// none.
  PokedexEntry toEntry({
    required String languageCode,
    required String pokemonName,
    required List<StoredAbility> abilities,
  }) {
    final language = flavorTexts.containsKey(languageCode)
        ? languageCode
        : fallbackLanguageCode;

    return PokedexEntry(
      languageCode: language,
      name: names[language] ?? names[fallbackLanguageCode] ?? pokemonName,
      genus: genera[language],
      description: switch (flavorTexts[language]) {
        final text? => cleanFlavorText(text),
        null => null,
      },
      abilityNames: {
        for (final ability in abilities)
          ability.name:
              ?(ability.names[language] ?? ability.names[fallbackLanguageCode]),
      },
    );
  }
}

/// The [text] of a game's text box as one paragraph.
///
/// Games break lines and pages with `\n` and `\f`, and split a word at the
/// end of a line with a soft hyphen. The oldest ones also write POKéMON in
/// capitals.
String cleanFlavorText(String text) {
  return text
      .replaceAll('­\n', '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll('POKéMON', 'Pokémon')
      .trim();
}
