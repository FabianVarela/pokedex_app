import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokedex_app/app/audio/audio.dart';

part 'pokedex_audio_state.dart';

/// Plays the cry of a Pokémon or reads its entry aloud, one at a time: each
/// stops the other, and both stop when the detail closes.
class PokedexAudioCubit extends Cubit<PokedexAudioState> {
  new({required this._voice, required this._cryPlayer})
    : super(const PokedexAudioState());

  final PokedexVoice _voice;
  final CryPlayer _cryPlayer;

  int _generation = 0;

  Future<void> playCry(String url) async {
    final generation = await _start(.cry);
    try {
      await _cryPlayer.play(url);
      _finish(generation);
    } on Object {
      _finish(generation, failure: .cry);
    }
  }

  /// Reads [text] aloud in [languageCode], the language it is written in.
  Future<void> speak(String text, {required String languageCode}) async {
    final generation = await _start(.voice);
    try {
      final spoken = await _voice.speak(text, languageCode: languageCode);
      _finish(generation, failure: spoken ? null : .voice);
    } on Object {
      _finish(generation, failure: .voice);
    }
  }

  Future<void> stop() async {
    _generation++;
    await _stopAll();
    if (!isClosed) emit(const PokedexAudioState());
  }

  @override
  Future<void> close() async {
    _generation++;
    await _stopAll();
    await super.close();
  }

  Future<int> _start(PokedexAudio audio) async {
    final generation = ++_generation;
    emit(PokedexAudioState(playing: audio));

    await _stopAll();
    return generation;
  }

  void _finish(int generation, {PokedexAudio? failure}) {
    if (isClosed || generation != _generation) return;
    emit(PokedexAudioState(failure: failure));
  }

  Future<void> _stopAll() async {
    await Future.wait([_voice.stop(), _cryPlayer.stop()]);
  }
}
