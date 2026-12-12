import 'package:equatable/equatable.dart';

/// A link to a resource of the API, as lists return them.
final class const NamedResource({
  required final int id,
  required final String name,
}) extends Equatable {
  /// Reads `{"name": ..., "url": ".../pokemon/25/"}`, taking the id from the
  /// end of the url.
  ///
  /// Throws a [FormatException] if [json] has another shape.
  factory fromJson(Object? json) {
    if (json case {'name': final String name, 'url': final String url}) {
      final segments = Uri.tryParse(url)?.pathSegments
          .where((segment) => segment.isNotEmpty);
      final id = int.tryParse(segments?.lastOrNull ?? '');
      if (id != null) return NamedResource(id: id, name: name);
    }
    throw FormatException('Invalid named resource', json);
  }

  @override
  List<Object?> get props => [id, name];
}
