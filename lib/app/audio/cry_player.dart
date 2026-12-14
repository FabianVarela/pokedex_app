import 'dart:async';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

/// Plays the cry of a Pokémon.
///
/// The `.ogg` file is downloaded once through the [BaseCacheManager] and
/// decoded in memory by SoLoud, the same way on every platform, the web
/// included: AVFoundation on iOS and macOS can't decode Ogg Vorbis.
class CryPlayer {
  new({required this._cache, SoLoud? soloud})
    : _soloud = soloud ?? SoLoud.instance;

  final BaseCacheManager _cache;
  final SoLoud _soloud;

  var _loads = 0;
  Completer<void>? _playing;
  AudioSource? _source;

  /// Plays the cry at [url] and completes when it ends or is stopped.
  ///
  /// The audio engine starts on the first cry, after a tap of the user, as
  /// browsers ask. Throws when the file can't be downloaded or decoded.
  Future<void> play(String url) async {
    await stop();

    final playing = _playing = Completer<void>();
    final AudioSource source;

    try {
      if (!_soloud.isInitialized) await _soloud.init();
      final file = await _cache.getSingleFile(url);

      source = await _soloud.loadMem(
        '$url#${_loads++}',
        await file.readAsBytes(),
      );
    } on Object {
      if (identical(_playing, playing)) _playing = null;
      rethrow;
    }

    if (playing.isCompleted) {
      await _soloud.disposeSource(source);
      return;
    }

    _source = source;
    _soloud.play(source);

    await Future.any([source.allInstancesFinished.first, playing.future]);
    if (identical(_playing, playing)) await stop();
  }

  /// Stops the cry in progress, if any, and frees its decoded audio.
  Future<void> stop() async {
    final playing = _playing;
    final source = _source;

    _playing = null;
    _source = null;

    if (playing != null && !playing.isCompleted) playing.complete();
    if (source != null) await _soloud.disposeSource(source);
  }
}
