import 'package:equatable/equatable.dart';

/// The stored names of an ability, by language code, such as `es`.
final class const StoredAbility({
  /// The name as the API uses it, such as `static`.
  required final String name,
  required final Map<String, String> names,
}) extends Equatable {
  @override
  List<Object?> get props => [name, names];
}
