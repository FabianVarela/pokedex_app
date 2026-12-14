import 'package:equatable/equatable.dart';

/// The stored texts of a species, each by language code, such as `es`.
final class const StoredSpecies({
  required final int id,
  required final Map<String, String> names,
  required final Map<String, String> genera,
  required final Map<String, String> flavorTexts,
}) extends Equatable {
  @override
  List<Object?> get props => [id, names, genera, flavorTexts];
}
