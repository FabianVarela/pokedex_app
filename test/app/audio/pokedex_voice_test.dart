import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_tts_plus/flutter_tts_plus.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/audio/audio.dart';

class _MockFlutterTts extends Mock implements FlutterTts;

void main() {
  const text = 'Cuando se enfada, descarga electricidad.';

  late _MockFlutterTts tts;
  late PokedexVoice voice;

  setUp(() {
    tts = _MockFlutterTts();
    voice = PokedexVoice(tts: tts);

    when(() => tts.awaitSpeakCompletion(true)).thenAnswer((_) async => 1);
    when(() => tts.setSharedInstance(true)).thenAnswer((_) async => 1);
    when(
      () => tts.setIosAudioCategory(.ambient, [
        .allowBluetooth,
        .allowBluetoothA2DP,
        .mixWithOthers,
      ], .voicePrompt),
    ).thenAnswer((_) async => 1);
    when(() => tts.setLanguage('es')).thenAnswer((_) async => 1);
    when(() => tts.speak(text)).thenAnswer((_) async => 1);
    when(() => tts.stop()).thenAnswer((_) async => 1);
  });

  group('PokedexVoice', () {
    test('reads the text in the given language', () async {
      // Act
      final spoken = await voice.speak(text, languageCode: 'es');

      // Assert
      expect(spoken, isTrue);
      verifyInOrder([
        () => tts.awaitSpeakCompletion(true),
        () => tts.setLanguage('es'),
        () => tts.speak(text),
      ]);
      verifyNever(() => tts.setSharedInstance(any()));
    });

    test('sets the engine up only once', () async {
      // Arrange
      await voice.speak(text, languageCode: 'es');

      // Act
      await voice.speak(text, languageCode: 'es');

      // Assert
      verify(() => tts.awaitSpeakCompletion(true)).called(1);
      verify(() => tts.speak(text)).called(2);
    });

    test('mixes with the audio of other apps on iOS', () async {
      // Arrange
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      // Act
      await voice.speak(text, languageCode: 'es');

      // Assert
      verifyInOrder([
        () => tts.setSharedInstance(true),
        () => tts.setIosAudioCategory(.ambient, [
          .allowBluetooth,
          .allowBluetoothA2DP,
          .mixWithOthers,
        ], .voicePrompt),
      ]);
    });

    test('stays silent without a voice for the language', () async {
      // Arrange
      when(() => tts.setLanguage('es')).thenAnswer((_) async => 0);

      // Act
      final spoken = await voice.speak(text, languageCode: 'es');

      // Assert
      expect(spoken, isFalse);
      verifyNever(() => tts.speak(any()));
    });

    test('stops the reading in progress', () async {
      // Arrange
      when(() => tts.speak(text)).thenAnswer((_) => Completer<int>().future);
      final speaking = voice.speak(text, languageCode: 'es');
      await pumpEventQueue();

      // Act
      await voice.stop();

      // Assert
      expect(await speaking, isTrue);
      verify(() => tts.stop()).called(1);
    });

    test('drops a reading stopped while it starts', () async {
      // Arrange
      final language = Completer<int>();
      when(() => tts.setLanguage('es')).thenAnswer((_) => language.future);
      final speaking = voice.speak(text, languageCode: 'es');
      await pumpEventQueue();

      // Act
      await voice.stop();
      language.complete(1);

      // Assert
      expect(await speaking, isTrue);
      verifyNever(() => tts.speak(any()));
    });

    test('does nothing when stopped without a reading', () async {
      // Act
      await voice.stop();

      // Assert
      verifyNever(() => tts.stop());
    });
  });
}
