import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  const device = AppDevice.light;

  Future<BuildContext> pumpShell(WidgetTester tester) async {
    await tester.pumpApp(const PokedexShell(child: Text('child')));
    return tester.element(find.text('child'));
  }

  group('PokedexShell', () {
    testWidgets('paints the shell behind its child', (tester) async {
      // Act
      await pumpShell(tester);

      // Assert
      final box = tester.widget<ColoredBox>(
        find.descendant(
          of: find.byType(PokedexShell),
          matching: find.byType(ColoredBox),
        ),
      );
      expect(box.color, device.shell);
    });

    testWidgets('colors a navigation bar to read on the shell', (tester) async {
      // Act
      final context = await pumpShell(tester);

      // Assert
      final theme = NavigationBarTheme.of(context);
      expect(theme.backgroundColor, device.shell);
      expect(theme.indicatorColor, device.shellIndicator);
      expect(
        theme.iconTheme!.resolve({WidgetState.selected})!.color,
        device.onShell,
      );
      expect(theme.iconTheme!.resolve({})!.color, device.onShellMuted);
      expect(theme.labelTextStyle!.resolve({})!.color, device.onShell);
    });

    testWidgets('colors a navigation rail to read on the shell', (
      tester,
    ) async {
      // Act
      final context = await pumpShell(tester);

      // Assert
      final theme = NavigationRailTheme.of(context);
      expect(theme.backgroundColor, device.shell);
      expect(theme.indicatorColor, device.shellIndicator);
      expect(theme.selectedIconTheme!.color, device.onShell);
      expect(theme.unselectedIconTheme!.color, device.onShellMuted);
      expect(theme.selectedLabelTextStyle!.color, device.onShell);
      expect(theme.unselectedLabelTextStyle!.color, device.onShell);
    });

    testWidgets('lights a switch in yellow while it is on', (tester) async {
      // Act
      final context = await pumpShell(tester);

      // Assert
      final theme = SwitchTheme.of(context);
      expect(
        theme.trackColor!.resolve({WidgetState.selected}),
        device.lightYellow,
      );
      expect(theme.trackColor!.resolve({}), device.shellEdge);
      expect(theme.thumbColor!.resolve({}), device.onShell);
    });
  });
}
