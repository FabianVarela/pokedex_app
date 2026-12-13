import 'package:material_ui/material_ui.dart';

/// The color of each Pokémon type, keyed by its API name, as in the Pokédex
/// design of the Figma Community.
abstract final class TypeColorTokens {
  static const Map<String, Color> byType = {
    'bug': Color(0xFFA7B723),
    'dark': Color(0xFF75574C),
    'dragon': Color(0xFF7037FF),
    'electric': Color(0xFFF9CF30),
    'fairy': Color(0xFFE69EAC),
    'fighting': Color(0xFFC12239),
    'fire': Color(0xFFF57D31),
    'flying': Color(0xFFA891EC),
    'ghost': Color(0xFF70559B),
    'grass': Color(0xFF74CB48),
    'ground': Color(0xFFDEC16B),
    'ice': Color(0xFF9AD6DF),
    'normal': Color(0xFFAAA67F),
    'poison': Color(0xFFA43E9E),
    'psychic': Color(0xFFFB5584),
    'rock': Color(0xFFB69E31),
    'steel': Color(0xFFB7B9D0),
    'stellar': Color(0xFF40B5A5),
    'water': Color(0xFF6493EB),
  };

  /// The color of a type without one of its own.
  static const unknown = Color(0xFF68A090);
}
