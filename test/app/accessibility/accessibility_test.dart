import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/router/app_router.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  late MockPokemonRepository repository;

  Future<void> expectAccessible(WidgetTester tester) async {
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  }

  Future<void> pumpScreen(
    WidgetTester tester,
    String location, {
    Size size = const Size(400, 800),
    ThemeData? theme,
  }) async {
    await tester.pumpRouterApp(
      AppRouter.create(initialLocation: location),
      dependencies: TestDependencies(pokemonRepository: repository),
      size: size,
      theme: theme,
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  setUp(() {
    repository = MockPokemonRepository();
    when(
      () => repository.getPage(
        offset: any(named: 'offset'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) => Stream.value(Right(page([1, 25], hasMore: false))));
    when(() => repository.getDetail(id: any(named: 'id')))
        .thenAnswer((_) => Stream.value(Right(detail(25))));
  });

  group('Accessibility', () {
    final screens = {
      'the list on a phone': ('/', const Size(400, 800)),
      'the detail on a phone': ('/pokemon/25', const Size(400, 800)),
      'the favorites on a phone': ('/favorites', const Size(400, 800)),
      'the list beside the detail': ('/pokemon/25', const Size(1280, 800)),
      'the not found page': ('/missingno', const Size(400, 800)),
    };

    final themes = {'light': AppTheme.light, 'dark': AppTheme.dark};

    for (final MapEntry(key: name, value: (location, size))
        in screens.entries) {
      for (final MapEntry(key: themeName, value: theme) in themes.entries) {
        testWidgets('meets the guidelines on $name in the $themeName theme', (
          tester,
        ) async {
          // Arrange
          final handle = tester.ensureSemantics();
          await pumpScreen(tester, location, size: size, theme: theme);

          // Act & Assert
          await expectAccessible(tester);
          handle.dispose();
        });
      }
    }

    for (final MapEntry(key: name, value: (location, size))
        in screens.entries) {
      testWidgets('lays out $name with large text', (tester) async {
        // Arrange
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        // Act
        await pumpScreen(tester, location, size: size);

        // Assert
        expect(tester.takeException(), isNull);
      });
    }
  });
}
