import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/app/cubit/cubit.dart';

import '../../helpers/helpers.dart';

void main() {
  late Storage storage;

  setUp(() {
    storage = initHydratedStorage();
  });

  group('AppLanguage', () {
    test('maps each language to its locale', () {
      // Act
      final locales = [
        for (final language in AppLanguage.values) language.locale,
      ];

      // Assert
      expect(locales, [null, const Locale('en'), const Locale('es')]);
    });
  });

  group('LanguageCubit', () {
    test('follows the system at first', () {
      // Act
      final state = LanguageCubit().state;

      // Assert
      expect(state, AppLanguage.system);
    });

    test('opens with the saved language', () {
      // Arrange
      when(() => storage.read('LanguageCubit'))
          .thenReturn({'language': 'spanish'});

      // Act
      final state = LanguageCubit().state;

      // Assert
      expect(state, AppLanguage.spanish);
    });

    test('follows the system when the saved language is unknown', () {
      // Arrange
      when(() => storage.read('LanguageCubit'))
          .thenReturn({'language': 'klingon'});

      // Act
      final state = LanguageCubit().state;

      // Assert
      expect(state, AppLanguage.system);
    });

    blocTest<LanguageCubit, AppLanguage>(
      'selects and saves a language',
      // Arrange
      build: LanguageCubit.new,
      // Act
      act: (cubit) => cubit.select(.english),
      // Assert
      expect: () => [AppLanguage.english],
      verify: (_) {
        verify(() => storage.write('LanguageCubit', {'language': 'english'}))
            .called(1);
      },
    );
  });
}
