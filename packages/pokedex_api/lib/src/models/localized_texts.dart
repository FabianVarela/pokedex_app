/// Reads the texts of a resource by language, such as its `names`:
/// `[{"name": "Pikachu", "language": {"name": "en", ...}}, ...]`, where
/// [field] is `name`.
///
/// When a language comes more than once, as the entries of each game do,
/// the last one wins: the API sorts them from the oldest game.
///
/// Throws a [FormatException] if an item has another shape.
Map<String, String> readLocalizedTexts(List<Object?> items, String field) {
  final texts = <String, String>{};
  for (final item in items) {
    if (item
        case final Map<String, Object?> map &&
            {'language': {'name': final String language}}) {
      if (map[field] case final String text) {
        texts[language] = text;
        continue;
      }
    }
    throw FormatException('Invalid localized $field', item);
  }
  return texts;
}
