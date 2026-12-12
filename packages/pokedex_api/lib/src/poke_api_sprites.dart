/// The URLs of the images of the PokéAPI sprites repository.
///
/// The list endpoint has no images, but the sprites follow the id. Building
/// the URL from the id shows a thumbnail per item without a detail request
/// for each one.
abstract final class PokeApiSprites {
  static const _base =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon';

  /// The 96x96 front sprite, light enough for a list.
  static String thumbnail(int id) => '$_base/$id.png';

  /// The 475x475 official artwork, for the detail.
  static String artwork(int id) => '$_base/other/official-artwork/$id.png';
}
