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

  group('ThemeCubit', () {
    test('follows the system at first', () {
      // Act
      final state = ThemeCubit().state;

      // Assert
      expect(state, ThemeMode.system);
    });

    blocTest<ThemeCubit, ThemeMode>(
      'switches to light from a dark screen',
      // Arrange
      build: ThemeCubit.new,
      // Act
      act: (cubit) => cubit.toggle(.dark),
      // Assert
      expect: () => [ThemeMode.light],
    );

    blocTest<ThemeCubit, ThemeMode>(
      'switches to dark from a light screen',
      // Arrange
      build: ThemeCubit.new,
      // Act
      act: (cubit) => cubit.toggle(.light),
      // Assert
      expect: () => [ThemeMode.dark],
    );

    test('opens with the saved mode', () {
      // Arrange
      when(() => storage.read('ThemeCubit')).thenReturn({'mode': 'dark'});

      // Act
      final state = ThemeCubit().state;

      // Assert
      expect(state, ThemeMode.dark);
    });

    test('follows the system when the saved mode is unknown', () {
      // Arrange
      when(() => storage.read('ThemeCubit')).thenReturn({'mode': 'sepia'});

      // Act
      final state = ThemeCubit().state;

      // Assert
      expect(state, ThemeMode.system);
    });

    blocTest<ThemeCubit, ThemeMode>(
      'saves the picked mode',
      // Arrange
      build: ThemeCubit.new,
      // Act
      act: (cubit) => cubit.toggle(.light),
      // Assert
      verify: (_) {
        verify(() => storage.write('ThemeCubit', {'mode': 'dark'})).called(1);
      },
    );
  });
}
