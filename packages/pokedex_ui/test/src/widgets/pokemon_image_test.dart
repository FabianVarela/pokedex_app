import 'dart:async';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

class _MockCacheManager extends Mock implements BaseCacheManager;

void main() {
  const url = 'https://sprites/25.png';

  late _MockCacheManager cacheManager;

  void answerWith(Stream<FileResponse> stream) {
    when(
      () => cacheManager.getFileStream(
        url,
        key: any(named: 'key'),
        headers: any(named: 'headers'),
        withProgress: any(named: 'withProgress'),
      ),
    ).thenAnswer((_) => stream);
  }

  setUp(() {
    cacheManager = _MockCacheManager();
    imageCache
      ..clear()
      ..clearLiveImages();
  });

  group('PokemonImage', () {
    testWidgets('shows a pokeball while the image loads', (tester) async {
      // Arrange
      final controller = StreamController<FileResponse>();
      addTearDown(controller.close);
      answerWith(controller.stream);

      // Act
      await tester.pumpApp(
        PokemonImage(url: url, size: 96, cacheManager: cacheManager),
      );

      // Assert
      expect(find.byKey(const Key('pokemonImage_loading')), findsOneWidget);
      expect(find.byType(PokeballIcon), findsOneWidget);
    });

    testWidgets('shows a pokeball when the image fails', (tester) async {
      // Arrange
      answerWith(Stream.error(Exception('offline')));

      // Act
      await tester.pumpApp(
        PokemonImage(url: url, cacheManager: cacheManager, pixelated: true),
      );
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump();

      // Assert
      expect(find.byKey(const Key('pokemonImage_error')), findsOneWidget);
      expect(find.byType(PokeballIcon), findsOneWidget);
    });

    testWidgets('exposes its label to screen readers', (tester) async {
      // Arrange
      answerWith(const Stream.empty());

      // Act
      await tester.pumpApp(
        PokemonImage(
          url: url,
          size: 96,
          semanticLabel: 'Pikachu',
          cacheManager: cacheManager,
        ),
      );

      // Assert
      expect(find.bySemanticsLabel('Pikachu'), findsOneWidget);
    });
  });
}
