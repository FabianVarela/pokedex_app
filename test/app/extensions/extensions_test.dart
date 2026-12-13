import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/app/extensions/extensions.dart';
import 'package:pokedex_app/l10n/l10n.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

void main() {
  group('FailureX', () {
    test('explains every failure', () async {
      // Arrange
      final l10n = await AppLocalizations.delegate.load(const Locale('en'));
      const failures = <Failure>[
        NetworkFailure(),
        NotFoundFailure(),
        ServerFailure(statusCode: 500),
        CacheFailure(),
        UnexpectedFailure(),
      ];

      // Act
      final messages = [for (final failure in failures) failure.message(l10n)];

      // Assert
      expect(messages, [
        l10n.networkFailureMessage,
        l10n.notFoundFailureMessage,
        l10n.serverFailureMessage,
        l10n.cacheFailureMessage,
        l10n.unexpectedFailureMessage,
      ]);
    });
  });

  group('PokemonTypeX', () {
    test('names every type in Spanish', () async {
      // Arrange
      final l10n = await AppLocalizations.delegate.load(const Locale('es'));

      // Act
      final labels = [for (final type in PokemonType.values) type.label(l10n)];

      // Assert
      expect(labels, [
        'Normal',
        'Lucha',
        'Volador',
        'Veneno',
        'Tierra',
        'Roca',
        'Bicho',
        'Fantasma',
        'Acero',
        'Fuego',
        'Agua',
        'Planta',
        'Eléctrico',
        'Psíquico',
        'Hielo',
        'Dragón',
        'Siniestro',
        'Hada',
        'Astral',
        'Desconocido',
      ]);
    });
  });

  group('PokemonStatKindX', () {
    test('labels every stat', () async {
      // Arrange
      final l10n = await AppLocalizations.delegate.load(const Locale('en'));

      // Act
      final labels = [
        for (final kind in PokemonStatKind.values) kind.label(l10n),
      ];

      // Assert
      expect(labels, ['HP', 'ATK', 'DEF', 'SATK', 'SDEF', 'SPD']);
    });
  });
}
