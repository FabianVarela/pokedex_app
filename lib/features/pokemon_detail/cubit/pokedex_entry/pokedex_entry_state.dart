part of 'pokedex_entry_cubit.dart';

enum PokedexEntryStatus { initial, loading, success, failure }

final class const PokedexEntryState({
  final PokedexEntryStatus status = .initial,

  /// The language asked for, which the entry may lack: then the entry
  /// comes in English.
  final String? languageCode,

  /// The entry on screen, which stays while another language loads.
  final PokedexEntry? entry,
}) extends Equatable {
  @override
  List<Object?> get props => [status, languageCode, entry];
}
