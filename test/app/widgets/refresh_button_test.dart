import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/widgets/refresh_button.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  const mouse = TargetPlatformVariant({
    TargetPlatform.macOS,
    TargetPlatform.windows,
    TargetPlatform.linux,
  });
  final touch = TargetPlatformVariant.mobile();

  Future<void> pumpButton(WidgetTester tester, RefreshCallback onRefresh) {
    return tester.pumpApp(
      Scaffold(
        appBar: AppBar(actions: [RefreshButton(onRefresh: onRefresh)]),
      ),
    );
  }

  group('RefreshButton', () {
    testWidgets('shows where the pointer is a mouse', (tester) async {
      // Act
      await pumpButton(tester, () async {});

      // Assert
      expect(find.byTooltip('Refresh'), findsOneWidget);
    }, variant: mouse);

    testWidgets('hides where pull to refresh works', (tester) async {
      // Act
      await pumpButton(tester, () async {});

      // Assert
      expect(find.byTooltip('Refresh'), findsNothing);
    }, variant: touch);

    testWidgets('spins and ignores clicks until the refresh ends', (
      tester,
    ) async {
      // Arrange
      final refresh = Completer<void>();
      var calls = 0;
      await pumpButton(tester, () {
        calls++;
        return refresh.future;
      });

      // Act
      await tester.tap(find.byTooltip('Refresh'));
      await tester.pump();
      await tester.tap(find.byTooltip('Refresh'));
      await tester.pump();

      // Assert
      expect(calls, 1);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      refresh.complete();
      await tester.pump();
      expect(find.byIcon(Icons.refresh), findsOneWidget);
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
  });
}
