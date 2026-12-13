import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/core/extensions/extensions.dart';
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
}
