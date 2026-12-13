import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/router/screen_page.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  Future<ModalRoute<Object?>> pumpPage(
    WidgetTester tester,
    ScreenPage<void> page,
  ) async {
    await tester.pumpApp(Navigator(pages: [page], onDidRemovePage: (_) {}));
    return ModalRoute.of(tester.element(find.text('Screen')))!;
  }

  Future<void> updatePage(
    WidgetTester tester,
    ScreenPage<void> Function(Widget child) page,
  ) async {
    for (final text in ['First', 'Second']) {
      await tester.pumpApp(
        Navigator(pages: [page(Text(text))], onDidRemovePage: (_) {}),
      );
    }
  }

  group('ScreenPage', () {
    testWidgets(
      'slides like iOS on Apple platforms',
      variant: const TargetPlatformVariant({.iOS, .macOS}),
      (tester) async {
        // Act
        final route = await pumpPage(
          tester,
          const ScreenPage(child: Text('Screen')),
        );

        // Assert
        expect(route, isA<CupertinoPageRoute<void>>());
        expect(route.settings, isA<ScreenPage<void>>());
      },
    );

    testWidgets(
      'uses the transition of the theme on Android and the rest',
      variant: const TargetPlatformVariant({.android, .windows, .linux}),
      (tester) async {
        // Act
        final route = await pumpPage(
          tester,
          const ScreenPage(child: Text('Screen')),
        );

        // Assert
        expect(route.runtimeType, MaterialPageRoute<void>);
      },
    );

    testWidgets(
      'uses the transition of Android on the web on any platform',
      variant: const TargetPlatformVariant({.android, .iOS, .macOS}),
      (tester) async {
        // Act
        final route = await pumpPage(
          tester,
          const ScreenPage(isWeb: true, child: Text('Screen')),
        );

        // Assert
        expect(route, isA<MaterialPageRoute<void>>());
        expect(route.runtimeType, isNot(MaterialPageRoute<void>));
        expect(
          route.transitionDuration,
          const FadeForwardsPageTransitionsBuilder().transitionDuration,
        );
      },
    );

    testWidgets(
      'shows the new child when the page changes with the same key',
      variant: const TargetPlatformVariant({.android, .iOS}),
      (tester) async {
        // Act
        await updatePage(tester, (child) {
          return ScreenPage(key: const ValueKey('page'), child: child);
        });

        // Assert
        expect(find.text('Second'), findsOneWidget);
        expect(find.text('First'), findsNothing);
      },
    );

    testWidgets('shows the new child on the web and when not animated', (
      tester,
    ) async {
      for (final animated in [true, false]) {
        // Act
        await updatePage(tester, (child) {
          return ScreenPage(
            key: ValueKey('page $animated'),
            animated: animated,
            isWeb: true,
            child: child,
          );
        });

        // Assert
        expect(find.text('Second'), findsOneWidget);
        expect(find.text('First'), findsNothing);
      }
    });

    testWidgets('shows up with no transition when not animated', (
      tester,
    ) async {
      // Act
      final route = await pumpPage(
        tester,
        const ScreenPage(animated: false, child: Text('Screen')),
      );

      // Assert
      expect(route, isA<PageRouteBuilder<void>>());
      expect(route.transitionDuration, Duration.zero);
      expect(route.reverseTransitionDuration, Duration.zero);
    });
  });
}
