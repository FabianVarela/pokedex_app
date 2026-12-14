import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/widgets/locale_listener.dart';
import 'package:pokedex_ui/pokedex_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  late List<Locale> locales;

  Widget inLocale(Locale locale) {
    return Builder(
      builder: (context) => Localizations.override(
        context: context,
        locale: locale,
        child: LocaleListener(
          listener: (_, locale) => locales.add(locale),
          child: const Text('child'),
        ),
      ),
    );
  }

  setUp(() {
    locales = [];
  });

  group('LocaleListener', () {
    testWidgets('tells the locale when it is first built', (tester) async {
      // Act
      await tester.pumpApp(inLocale(const Locale('en')));

      // Assert
      expect(locales, [const Locale('en')]);
      expect(find.text('child'), findsOneWidget);
    });

    testWidgets('tells each change of locale', (tester) async {
      // Arrange
      await tester.pumpApp(inLocale(const Locale('en')));

      // Act
      await tester.pumpApp(inLocale(const Locale('es')));

      // Assert
      expect(locales, [const Locale('en'), const Locale('es')]);
    });

    testWidgets('stays quiet when the locale is the same', (tester) async {
      // Arrange
      await tester.pumpApp(inLocale(const Locale('en')));

      // Act
      await tester.pumpApp(inLocale(const Locale('en')));

      // Assert
      expect(locales, [const Locale('en')]);
    });
  });
}
