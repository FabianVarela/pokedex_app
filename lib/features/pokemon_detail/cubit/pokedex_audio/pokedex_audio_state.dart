part of 'pokedex_audio_cubit.dart';

enum PokedexAudio { cry, voice }

final class const PokedexAudioState({
  /// What is playing, or null when nothing is.
  final PokedexAudio? playing,

  /// What could not play the last time: the cry, which could not be
  /// downloaded, or the voice, which the device lacks for the language.
  final PokedexAudio? failure,
}) extends Equatable {
  @override
  List<Object?> get props => [playing, failure];
}
