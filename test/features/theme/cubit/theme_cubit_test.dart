import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/features/theme/theme.dart';

void main() {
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
  });
}
