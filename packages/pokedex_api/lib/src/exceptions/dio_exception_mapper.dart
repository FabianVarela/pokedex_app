import 'package:dio/dio.dart';
import 'package:pokedex_api/src/exceptions/poke_api_exception.dart';

/// Translates a [DioException] to a [PokeApiException].
extension DioExceptionMapper on DioException {
  PokeApiException toPokeApiException() {
    return switch (type) {
      .connectionTimeout ||
      .sendTimeout ||
      .receiveTimeout ||
      .transformTimeout ||
      .connectionError => const PokeApiNetworkException(),
      .badResponse when response?.statusCode == 404 =>
        const PokeApiNotFoundException(),
      .badResponse => PokeApiServerException(response?.statusCode),
      .badCertificate || .cancel || .unknown => const PokeApiUnknownException(),
    };
  }
}
