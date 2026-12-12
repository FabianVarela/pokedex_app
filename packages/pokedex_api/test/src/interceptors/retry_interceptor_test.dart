import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_api/pokedex_api.dart';
import 'package:test/test.dart';

import '../../helpers/mock_adapter.dart';

void main() {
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

    /// Answers each request with the next of [answers]: a [ResponseBody], or
    /// a function that builds the error for the request, as adapters do.
    void answerInOrder(List<Object> answers) {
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
        DioException.connectionError(
          requestOptions: options,
          reason: 'offline',
        );

    test('retries a 5xx answer and returns the next success', () async {
      answerInOrder([
        jsonBody(null, statusCode: 503),
        jsonBody({'ok': true}),
      ]);

      final response = await dio.get<Object?>('pokemon');

      expect(response.data, {'ok': true});
      verify(anyFetch(adapter)).called(2);
      expect(delays, [const Duration(milliseconds: 400)]);
    });

    test('retries a 429 answer', () async {
      answerInOrder([jsonBody(null, statusCode: 429), jsonBody('ok')]);

      expect((await dio.get<Object?>('pokemon')).data, 'ok');
    });

    test('retries a connection error', () async {
      answerInOrder([connectionError, jsonBody('ok')]);

      expect((await dio.get<Object?>('pokemon')).data, 'ok');
    });

    test('gives up after two retries, doubling the wait', () async {
      answerInOrder([connectionError, connectionError, connectionError]);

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
      answerInOrder([jsonBody(null, statusCode: 404)]);

      await expectLater(
        dio.get<Object?>('pokemon'),
        throwsA(isA<DioException>()),
      );
      verify(anyFetch(adapter)).called(1);
    });

    test('does not retry a request other than GET', () async {
      answerInOrder([jsonBody(null, statusCode: 503)]);

      await expectLater(
        dio.post<Object?>('pokemon'),
        throwsA(isA<DioException>()),
      );
      verify(anyFetch(adapter)).called(1);
    });

    test('does not retry a cancelled request', () async {
      answerInOrder([
        (RequestOptions options) => DioException.requestCancelled(
          requestOptions: options,
          reason: 'cancelled',
        ),
      ]);

      await expectLater(
        dio.get<Object?>('pokemon'),
        throwsA(isA<DioException>()),
      );
      verify(anyFetch(adapter)).called(1);
    });
  });
}
