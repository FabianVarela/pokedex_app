import 'package:pokedex_app/l10n/gen/app_localizations.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

/// What each [Failure] means to the user.
extension FailureX on Failure {
  String message(AppLocalizations l10n) {
    return switch (this) {
      NetworkFailure() => l10n.networkFailureMessage,
      NotFoundFailure() => l10n.notFoundFailureMessage,
      ServerFailure() => l10n.serverFailureMessage,
      CacheFailure() => l10n.cacheFailureMessage,
      UnexpectedFailure() => l10n.unexpectedFailureMessage,
    };
  }
}
