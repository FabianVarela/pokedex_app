import 'package:equatable/equatable.dart';

/// A stored [value] and when it was saved, so the caller can decide whether
/// it is still fresh.
final class const Cached<T>({
  required final T value,
  required final DateTime fetchedAt,
}) extends Equatable {
  @override
  List<Object?> get props => [value, fetchedAt];
}
