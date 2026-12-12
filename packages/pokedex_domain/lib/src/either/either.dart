import 'package:equatable/equatable.dart';

/// The outcome of an operation: a [Left] with what went wrong, or a [Right]
/// with the value.
///
/// It is sealed, so a `switch` over it must handle both cases.
sealed class const Either<L, R>() extends Equatable {
  /// Reduces both cases to a single value.
  T fold<T>(T Function(L left) onLeft, T Function(R right) onRight) {
    return switch (this) {
      Left(:final value) => onLeft(value),
      Right(:final value) => onRight(value),
    };
  }

  /// Transforms the value of a [Right] and leaves a [Left] as it is.
  Either<L, T> map<T>(T Function(R right) transform) {
    return switch (this) {
      Left(:final value) => Left(value),
      Right(:final value) => Right(transform(value)),
    };
  }
}

/// The failed case of an [Either].
final class const Left<L, R>(
  /// What went wrong.
  final L value,
) extends Either<L, R> {
  @override
  List<Object?> get props => [value];
}

/// The successful case of an [Either].
final class const Right<L, R>(
  /// The result of the operation.
  final R value,
) extends Either<L, R> {
  @override
  List<Object?> get props => [value];
}
