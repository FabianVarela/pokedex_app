import 'dart:math' as math;

import 'package:dio/dio.dart';

/// Retries a failed GET request that may succeed if sent again.
///
/// It retries timeouts, connection errors, 429 and 5xx answers, waiting
/// longer before each attempt. Other methods are never retried, since they
/// may not be safe to repeat.
class RetryInterceptor extends Interceptor {
  /// Retries the requests of `dio` up to [maxRetries] times, waiting
  /// [baseDelay], then twice as long, and so on.
  ///
  /// [delay] waits for the given time; tests replace it to run instantly.
  new({
    required this._dio,
    this.maxRetries = 2,
    this.baseDelay = const Duration(milliseconds: 400),
    Future<void> Function(Duration duration)? delay,
  }) : _delay = delay ?? Future<void>.delayed;

  /// The key in `RequestOptions.extra` that counts the retries.
  static const attemptKey = 'retry_attempt';

  final Dio _dio;
  final Future<void> Function(Duration duration) _delay;

  /// How many times a request is sent again at most.
  final int maxRetries;

  /// How long to wait before the first retry.
  final Duration baseDelay;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final attempt = options.extra[attemptKey] as int? ?? 0;

    if (attempt >= maxRetries || !_isRetryable(err)) {
      return handler.next(err);
    }

    await _delay(baseDelay * math.pow(2, attempt));
    options.extra[attemptKey] = attempt + 1;

    try {
      handler.resolve(await _dio.fetch<Object?>(options));
    } on DioException catch (error) {
      handler.next(error);
    }
  }

  bool _isRetryable(DioException err) {
    if (err.requestOptions.method.toUpperCase() != 'GET') return false;

    return switch (err.type) {
      .connectionTimeout ||
      .sendTimeout ||
      .receiveTimeout ||
      .connectionError => true,
      .badResponse => switch (err.response?.statusCode) {
        429 => true,
        final int code => code >= 500,
        null => false,
      },
      _ => false,
    };
  }
}
