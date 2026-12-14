import 'package:equatable/equatable.dart';
import 'package:pokedex_api/src/models/localized_texts.dart';

/// The fields of `GET /ability/{name}` the app uses.
final class const AbilityResponse({
  /// The name as the API uses it in paths, such as `static`.
  required final String name,

  /// The name to show by language code, such as `es` to
  /// `Electricidad Estática`.
  required final Map<String, String> names,
}) extends Equatable {
  /// Throws a [FormatException] if [json] has another shape.
  factory fromJson(Object? json) {
    if (json case {
      'name': final String name,
      'names': final List<Object?> names,
    }) {
      return AbilityResponse(
        name: name,
        names: readLocalizedTexts(names, 'name'),
      );
    }
    throw FormatException('Invalid ability', json);
  }

  @override
  List<Object?> get props => [name, names];
}
