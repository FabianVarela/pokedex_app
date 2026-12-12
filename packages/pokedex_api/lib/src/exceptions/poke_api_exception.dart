/// An error of the PokéAPI client.
///
/// The client never lets a `DioException` out: it translates every error to
/// one of these, so its callers do not depend on Dio.
sealed class const PokeApiException() implements Exception;

/// The server could not be reached: no connection or a timeout.
final class const PokeApiNetworkException() extends PokeApiException;

/// The server answered 404.
final class const PokeApiNotFoundException() extends PokeApiException;

/// The server answered with any other error status.
final class const PokeApiServerException(
  /// The HTTP status code, when there is one.
  final int? statusCode,
) extends PokeApiException;

/// The response did not have the expected format.
final class const PokeApiFormatException() extends PokeApiException;

/// Anything else, such as a bad certificate.
final class const PokeApiUnknownException() extends PokeApiException;
