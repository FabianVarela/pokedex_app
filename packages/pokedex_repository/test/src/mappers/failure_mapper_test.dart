import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_domain/pokedex_domain.dart';
import 'package:pokedex_repository/src/mappers/failure_mapper.dart';

void main() {
  group('PokeApiExceptionMapper', () {
    final expectations = <PokeApiException, Failure>{
      const PokeApiNetworkException(): const NetworkFailure(),
      const PokeApiNotFoundException(): const NotFoundFailure(),
      const PokeApiServerException(503): const ServerFailure(statusCode: 503),
      const PokeApiFormatException(): const UnexpectedFailure(),
      const PokeApiUnknownException(): const UnexpectedFailure(),
    };

    for (final MapEntry(key: exception, value: failure)
        in expectations.entries) {
      test('maps ${exception.runtimeType} to ${failure.runtimeType}', () {
        // Act
        final result = exception.toFailure();

        // Assert
        expect(result, failure);
      });
    }
  });
}
