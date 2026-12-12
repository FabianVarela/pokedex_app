import 'package:dio/dio.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:pokedex_api/src/exceptions/dio_exception_mapper.dart';
import 'package:test/test.dart';

void main() {
  DioException exception(DioExceptionType type, {int? statusCode}) {
    final options = RequestOptions(path: 'pokemon');
    return DioException(
      requestOptions: options,
      type: type,
      response: statusCode == null
          ? null
          : Response<void>(requestOptions: options, statusCode: statusCode),
    );
  }

  group('DioExceptionMapper', () {
    const networkTypes = [
      DioExceptionType.connectionTimeout,
      DioExceptionType.sendTimeout,
      DioExceptionType.receiveTimeout,
      DioExceptionType.transformTimeout,
      DioExceptionType.connectionError,
    ];
    for (final type in networkTypes) {
      test('maps $type to a network exception', () {
        // Act & Assert
        expect(
          exception(type).toPokeApiException(),
          isA<PokeApiNetworkException>(),
        );
      });
    }

    test('maps a 404 to a not found exception', () {
      // Act & Assert
      expect(
        exception(.badResponse, statusCode: 404).toPokeApiException(),
        isA<PokeApiNotFoundException>(),
      );
    });

    test('maps any other bad response to a server exception', () {
      // Act & Assert
      expect(
        exception(.badResponse, statusCode: 503).toPokeApiException(),
        isA<PokeApiServerException>().having(
          (e) => e.statusCode,
          'statusCode',
          503,
        ),
      );
    });

    const unknownTypes = [
      DioExceptionType.badCertificate,
      DioExceptionType.cancel,
      DioExceptionType.unknown,
    ];
    for (final type in unknownTypes) {
      test('maps $type to an unknown exception', () {
        // Act & Assert
        expect(
          exception(type).toPokeApiException(),
          isA<PokeApiUnknownException>(),
        );
      });
    }
  });
}
