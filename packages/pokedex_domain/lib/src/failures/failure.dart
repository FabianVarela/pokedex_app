import 'package:equatable/equatable.dart';

/// An expected error, in terms the app can act on.
///
/// The data layer translates its exceptions to one of these, so neither Dio
/// nor Drift leak into the presentation layer.
sealed class const Failure() extends Equatable {
  @override
  List<Object?> get props => [];
}

/// The server could not be reached: no connection or a timeout.
final class const NetworkFailure() extends Failure;

/// The requested resource does not exist.
final class const NotFoundFailure() extends Failure;

/// The server answered with an error.
final class const ServerFailure({
  /// The HTTP status code, when there is one.
  final int? statusCode,
}) extends Failure {
  @override
  List<Object?> get props => [statusCode];
}

/// The local storage could not be read or written.
final class const CacheFailure() extends Failure;

/// Anything else, such as a response with an unexpected format.
final class const UnexpectedFailure() extends Failure;
