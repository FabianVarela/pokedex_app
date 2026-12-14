import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/features/pokemon_detail/pokemon_detail.dart';

import '../../../helpers/helpers.dart';

void main() {
  const url = 'https://cries.test/25.ogg';
  const text = 'Pikachu. Pokémon Ratón.';

  late MockPokedexVoice voice;
  late MockCryPlayer cryPlayer;

  PokedexAudioCubit buildCubit() {
    return PokedexAudioCubit(voice: voice, cryPlayer: cryPlayer);
  }

  setUp(() {
    voice = MockPokedexVoice();
    cryPlayer = MockCryPlayer();
    when(voice.stop).thenAnswer((_) async {});
    when(cryPlayer.stop).thenAnswer((_) async {});
    when(() => cryPlayer.play(url)).thenAnswer((_) async {});
    when(() => voice.speak(text, languageCode: 'es'))
        .thenAnswer((_) async => true);
  });

  group('PokedexAudioCubit', () {
    test('starts silent', () {
      // Act
      final state = buildCubit().state;

      // Assert
      expect(state, const PokedexAudioState());
    });

    blocTest<PokedexAudioCubit, PokedexAudioState>(
      'plays the cry after silencing the voice',
      // Arrange
      build: buildCubit,
      // Act
      act: (cubit) => cubit.playCry(url),
      // Assert
      expect: () => const [
        PokedexAudioState(playing: .cry),
        PokedexAudioState(),
      ],
      verify: (_) => verifyInOrder([voice.stop, () => cryPlayer.play(url)]),
    );

    blocTest<PokedexAudioCubit, PokedexAudioState>(
      'tells when the cry could not be played',
      // Arrange
      setUp: () =>
          when(() => cryPlayer.play(url))
              .thenThrow(const HttpExceptionWithStatus(404, 'Not found')),
      build: buildCubit,
      // Act
      act: (cubit) => cubit.playCry(url),
      // Assert
      expect: () => const [
        PokedexAudioState(playing: .cry),
        PokedexAudioState(failure: .cry),
      ],
    );

    blocTest<PokedexAudioCubit, PokedexAudioState>(
      'reads the entry aloud after silencing the cry',
      // Arrange
      build: buildCubit,
      // Act
      act: (cubit) => cubit.speak(text, languageCode: 'es'),
      // Assert
      expect: () => const [
        PokedexAudioState(playing: .voice),
        PokedexAudioState(),
      ],
      verify: (_) => verifyInOrder([
        cryPlayer.stop,
        () => voice.speak(text, languageCode: 'es'),
      ]),
    );

    blocTest<PokedexAudioCubit, PokedexAudioState>(
      'tells when the device has no voice for the language',
      // Arrange
      setUp: () =>
          when(() => voice.speak(text, languageCode: 'es'))
              .thenAnswer((_) async => false),
      build: buildCubit,
      // Act
      act: (cubit) => cubit.speak(text, languageCode: 'es'),
      // Assert
      expect: () => const [
        PokedexAudioState(playing: .voice),
        PokedexAudioState(failure: .voice),
      ],
    );

    blocTest<PokedexAudioCubit, PokedexAudioState>(
      'tells when the voice fails',
      // Arrange
      setUp: () =>
          when(() => voice.speak(text, languageCode: 'es'))
              .thenThrow(Exception('engine')),
      build: buildCubit,
      // Act
      act: (cubit) => cubit.speak(text, languageCode: 'es'),
      // Assert
      expect: () => const [
        PokedexAudioState(playing: .voice),
        PokedexAudioState(failure: .voice),
      ],
    );

    blocTest<PokedexAudioCubit, PokedexAudioState>(
      'replaces the cry in progress with the voice',
      // Arrange
      setUp: () =>
          when(() => cryPlayer.play(url))
              .thenAnswer((_) => Completer<void>().future),
      build: buildCubit,
      // Act
      act: (cubit) async {
        unawaited(cubit.playCry(url));
        await pumpEventQueue();
        await cubit.speak(text, languageCode: 'es');
      },
      // Assert
      expect: () => const [
        PokedexAudioState(playing: .cry),
        PokedexAudioState(playing: .voice),
        PokedexAudioState(),
      ],
    );

    test('stops what is playing', () async {
      // Arrange
      when(() => cryPlayer.play(url))
          .thenAnswer((_) => Completer<void>().future);
      final cubit = buildCubit();
      addTearDown(cubit.close);
      unawaited(cubit.playCry(url));
      await pumpEventQueue();
      clearInteractions(voice);
      clearInteractions(cryPlayer);

      // Act
      await cubit.stop();

      // Assert
      expect(cubit.state, const PokedexAudioState());
      verify(voice.stop).called(1);
      verify(cryPlayer.stop).called(1);
    });

    test('stops the audio when it closes', () async {
      // Arrange
      final cubit = buildCubit();

      // Act
      await cubit.close();

      // Assert
      verify(voice.stop).called(1);
      verify(cryPlayer.stop).called(1);
    });

    test('stays quiet when it closes while stopping', () async {
      // Arrange
      final stopping = Completer<void>();
      final stops = [stopping.future, Future<void>.value()];
      when(voice.stop).thenAnswer((_) => stops.removeAt(0));
      final cubit = buildCubit();
      final states = <PokedexAudioState>[];
      final subscription = cubit.stream.listen(states.add);
      addTearDown(subscription.cancel);
      final stop = cubit.stop();

      // Act
      await cubit.close();
      stopping.complete();
      await stop;

      // Assert
      expect(states, isEmpty);
    });
  });
}
