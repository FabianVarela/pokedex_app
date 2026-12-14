import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts_plus/flutter_tts_plus.dart';

/// The voice of the Pokédex: reads an entry aloud with the text-to-speech
/// engine of the device, or of the browser on the web.
class PokedexVoice {
  new({FlutterTts? tts}) : _tts = tts ?? FlutterTts();

  final FlutterTts _tts;

  Future<void>? _configured;
  Completer<void>? _speaking;

  /// Reads [text] aloud in [languageCode] and completes when the reading ends
  /// or is stopped.
  ///
  /// Returns `false`, without speaking, when the device has no voice for
  /// [languageCode].
  Future<bool> speak(String text, {required String languageCode}) async {
    await stop();

    final speaking = _speaking = Completer<void>();

    try {
      await (_configured ??= _configure());
      if (await _tts.setLanguage(languageCode) != 1) return false;

      if (speaking.isCompleted) return true;
      await Future.any([_tts.speak(text), speaking.future]);

      return true;
    } finally {
      if (identical(_speaking, speaking)) _speaking = null;
    }
  }

  /// Stops the reading in progress, if any.
  Future<void> stop() async {
    final speaking = _speaking;

    if (speaking == null) return;
    _speaking = null;

    speaking.complete();
    await _tts.stop();
  }

  Future<void> _configure() async {
    await _tts.awaitSpeakCompletion(true);
    if (kIsWeb || defaultTargetPlatform != .iOS) return;

    await _tts.setSharedInstance(true);
    await _tts.setIosAudioCategory(.ambient, [
      .allowBluetooth,
      .allowBluetoothA2DP,
      .mixWithOthers,
    ], .voicePrompt);
  }
}
