/// How the Pokédex writes numbers and names.
abstract final class PokedexFormat {
  /// The number with three digits at least, such as `#025` or `#10278`.
  static String number(int id) => '#${id.toString().padLeft(3, '0')}';

  /// The name with each word capitalized, such as `Mr Mime` for `mr-mime`.
  static String name(String apiName) {
    return apiName
        .split('-')
        .where((word) => word.isNotEmpty)
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }
}
