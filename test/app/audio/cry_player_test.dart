import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/audio/audio.dart';

import '../../helpers/helpers.dart';

class _MockSoLoud extends Mock implements SoLoud {
  @override
  void setInaudibleBehavior(SoundHandle handle, bool mustTick, bool kill) {}
}

class _MockAudioSource extends Mock implements AudioSource;

void main() {
  const url = 'https://cries.test/25.ogg';
  final bytes = Uint8List.fromList([1, 2, 3]);

  late MockCacheManager cache;
  late _MockSoLoud soloud;
  late _MockAudioSource source;
  late StreamController<void> finished;
  late CryPlayer player;

  setUpAll(() {
    registerFallbackValue(Uint8List(0));
    registerFallbackValue(_MockAudioSource());
  });

  setUp(() async {
    cache = MockCacheManager();
    soloud = _MockSoLoud();
    source = _MockAudioSource();
    finished = StreamController<void>.broadcast();
    player = CryPlayer(cache: cache, soloud: soloud);

    final file = await MemoryCacheSystem().createFile('25.ogg');
    await file.writeAsBytes(bytes);
    when(() => cache.getSingleFile(url)).thenAnswer((_) async => file);
    when(() => soloud.isInitialized).thenReturn(true);
    when(() => soloud.init()).thenAnswer((_) async {});
    when(() => soloud.loadMem(any(), any())).thenAnswer((_) async => source);
    when(() => soloud.play(any())).thenReturn(const SoundHandle(1));
    when(() => soloud.disposeSource(any())).thenAnswer((_) async {});
    when(() => source.allInstancesFinished).thenAnswer((_) => finished.stream);
  });

  group('CryPlayer', () {
    test('starts the audio engine with the first cry', () async {
      // Arrange
      when(() => soloud.isInitialized).thenReturn(false);

      // Act
      unawaited(player.play(url));
      await pumpEventQueue();

      // Assert
      verify(() => soloud.init()).called(1);
    });

    test('plays the cached cry and frees it when it ends', () async {
      // Arrange
      final playing = player.play(url);
      await pumpEventQueue();

      // Act
      finished.add(null);
      await playing;

      // Assert
      verifyNever(() => soloud.init());
      verifyInOrder([
        () => soloud.loadMem('$url#0', bytes),
        () => soloud.play(source),
        () => soloud.disposeSource(source),
      ]);
    });

    test('stops the cry in progress', () async {
      // Arrange
      final playing = player.play(url);
      await pumpEventQueue();

      // Act
      await player.stop();
      await playing;

      // Assert
      verify(() => soloud.disposeSource(source)).called(1);
    });

    test('replaces the cry in progress with a new one', () async {
      // Arrange
      final first = player.play(url);
      await pumpEventQueue();

      // Act
      unawaited(player.play(url));
      await first;
      await pumpEventQueue();

      // Assert
      verify(() => soloud.loadMem('$url#0', bytes)).called(1);
      verify(() => soloud.loadMem('$url#1', bytes)).called(1);
      verify(() => soloud.disposeSource(source)).called(1);
    });

    test('drops a cry stopped while it loads', () async {
      // Arrange
      final loaded = Completer<AudioSource>();
      when(() => soloud.loadMem(any(), any())).thenAnswer((_) => loaded.future);
      final playing = player.play(url);
      await pumpEventQueue();

      // Act
      await player.stop();
      loaded.complete(source);
      await playing;

      // Assert
      verifyNever(() => soloud.play(any()));
      verify(() => soloud.disposeSource(source)).called(1);
    });

    test('fails when the cry cannot be downloaded', () async {
      // Arrange
      when(() => cache.getSingleFile(url))
          .thenThrow(const HttpExceptionWithStatus(404, 'Not found'));

      // Act
      final playing = player.play(url);

      // Assert
      await expectLater(playing, throwsA(isA<HttpExceptionWithStatus>()));
      await player.stop();
      verifyNever(() => soloud.disposeSource(any()));
    });
  });
}
