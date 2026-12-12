import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

/// Translates an error of the API client to a domain [Failure].
extension PokeApiExceptionMapper on PokeApiException {
  Failure toFailure() {
    return switch (this) {
      PokeApiNetworkException() => const NetworkFailure(),
      PokeApiNotFoundException() => const NotFoundFailure(),
      PokeApiServerException(:final statusCode) => ServerFailure(
        statusCode: statusCode,
      ),
      PokeApiFormatException() ||
      PokeApiUnknownException() => const UnexpectedFailure(),
    };
  }
}
