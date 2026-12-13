import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';
import 'package:pokedex_app/app/widgets/language_menu_button.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  late MockLanguageCubit cubit;

  Future<void> pumpButton(WidgetTester tester) {
    return tester.pumpApp(
      Scaffold(appBar: AppBar(actions: const [LanguageMenuButton()])),
      dependencies: TestDependencies(languageCubit: cubit),
    );
  }

  setUp(() {
    cubit = MockLanguageCubit();
    whenListen(
      cubit,
      const Stream<AppLanguage>.empty(),
      initialState: AppLanguage.spanish,
    );
  });

  group('LanguageMenuButton', () {
    testWidgets('lists every language and checks the selected one', (
      tester,
    ) async {
      // Arrange
      await pumpButton(tester);

      // Act
      await tester.tap(find.byTooltip('Language'));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('System language'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);
      final items = tester.widgetList<CheckedPopupMenuItem<AppLanguage>>(
        find.byType(CheckedPopupMenuItem<AppLanguage>),
      );
      expect([for (final item in items) item.checked], [false, false, true]);
    });

    testWidgets('selects the tapped language', (tester) async {
      // Arrange
      await pumpButton(tester);
      await tester.tap(find.byTooltip('Language'));
      await tester.pumpAndSettle();

      // Act
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();

      // Assert
      verify(() => cubit.select(AppLanguage.english)).called(1);
    });
  });
}
