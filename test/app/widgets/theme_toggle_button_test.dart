import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/widgets/theme_toggle_button.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  late MockThemeCubit cubit;

  setUp(() {
    cubit = MockThemeCubit();
    whenListen(
      cubit,
      const Stream<ThemeMode>.empty(),
      initialState: ThemeMode.system,
    );
  });

  group('ThemeToggleButton', () {
    testWidgets('switches the theme from the one on screen', (tester) async {
      // Arrange
      await tester.pumpApp(
        Scaffold(appBar: AppBar(actions: const [ThemeToggleButton()])),
        dependencies: TestDependencies(themeCubit: cubit),
      );

      // Act
      await tester.tap(find.byTooltip('Switch light and dark theme'));

      // Assert
      expect(find.byIcon(Icons.dark_mode), findsOneWidget);
      verify(() => cubit.toggle(Brightness.light)).called(1);
    });
  });
}
