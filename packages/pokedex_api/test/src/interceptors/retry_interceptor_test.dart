import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:test/test.dart';

import '../../helpers/mock_adapter.dart';

void main() {
  void answerInOrder(MockHttpClientAdapter adapter, List<Object> answers) {
    final queue = [...answers];
    when(anyFetch(adapter)).thenAnswer((invocation) async {
      final options = invocation.positionalArguments.first as RequestOptions;
      return switch (queue.removeAt(0)) {
        final DioException Function(RequestOptions) error => throw error(
          options,
        ),
        final answer => answer as ResponseBody,
      };
    });
  }

  DioException connectionError(RequestOptions options) =>
      DioException.connectionError(requestOptions: options, reason: 'offline');

  group('RetryInterceptor', () {
    late MockHttpClientAdapter adapter;
    late Dio dio;
    late List<Duration> delays;

    setUpAll(() => registerFallbackValue(RequestOptions()));

    setUp(() {
      adapter = MockHttpClientAdapter();
      delays = [];
      dio = Dio(BaseOptions(baseUrl: 'https://example.com/'))
        ..httpClientAdapter = adapter;
      dio.interceptors.add(
        RetryInterceptor(
          dio: dio,
          delay: (duration) async => delays.add(duration),
        ),
      );
    });

    test('retries a 5xx answer and returns the next success', () async {
      // Arrange
      answerInOrder(adapter, [
        jsonBody(null, statusCode: 503),
        jsonBody({'ok': true}),
      ]);

      // Act
      final response = await dio.get<Object?>('pokemon');

      // Assert
      expect(response.data, {'ok': true});
      verify(anyFetch(adapter)).called(2);
      expect(delays, [const Duration(milliseconds: 400)]);
    });

    test('retries a 429 answer', () async {
      // Arrange
      answerInOrder(adapter, [jsonBody(null, statusCode: 429), jsonBody('ok')]);

      // Act & Assert
      expect((await dio.get<Object?>('pokemon')).data, 'ok');
    });

    test('retries a connection error', () async {
      // Arrange
      answerInOrder(adapter, [connectionError, jsonBody('ok')]);

      // Act & Assert
      expect((await dio.get<Object?>('pokemon')).data, 'ok');
    });

    test('gives up after two retries, doubling the wait', () async {
      // Arrange
      answerInOrder(adapter, [
        connectionError,
        connectionError,
        connectionError,
      ]);

      // Act & Assert
      await expectLater(
        dio.get<Object?>('pokemon'),
        throwsA(
          isA<DioException>().having(
            (e) => e.type,
            'type',
            DioExceptionType.connectionError,
          ),
        ),
      );
      verify(anyFetch(adapter)).called(3);
      expect(delays, const [
        Duration(milliseconds: 400),
        Duration(milliseconds: 800),
      ]);
    });

    test('does not retry a 4xx answer', () async {
      // Arrange
      answerInOrder(adapter, [jsonBody(null, statusCode: 404)]);

      // Act & Assert
      await expectLater(
        dio.get<Object?>('pokemon'),
        throwsA(isA<DioException>()),
      );
      verify(anyFetch(adapter)).called(1);
    });

    test('does not retry a request other than GET', () async {
      // Arrange
      answerInOrder(adapter, [jsonBody(null, statusCode: 503)]);

      // Act & Assert
      await expectLater(
        dio.post<Object?>('pokemon'),
        throwsA(isA<DioException>()),
      );
      verify(anyFetch(adapter)).called(1);
    });

    test('does not retry a cancelled request', () async {
      // Arrange
      answerInOrder(adapter, [
        (RequestOptions options) => DioException.requestCancelled(
          requestOptions: options,
          reason: 'cancelled',
        ),
      ]);

      // Act & Assert
      await expectLater(
        dio.get<Object?>('pokemon'),
        throwsA(isA<DioException>()),
      );
      verify(anyFetch(adapter)).called(1);
    });
  });
}
