import 'package:equatable/equatable.dart';
import 'package:pokedex_api/src/models/named_resource.dart';

/// The answer of `GET /pokemon?limit={n}&offset={m}`.
final class const PokemonListResponse({
  required final int count,
  required final bool hasNext,
  required final List<NamedResource> results,
}) extends Equatable {
  /// Throws a [FormatException] if [json] has another shape.
  factory fromJson(Object? json) {
    if (json case {
      'count': final int count,
      'next': final String? next,
      'results': final List<Object?> results,
    }) {
      return PokemonListResponse(
        count: count,
        hasNext: next != null,
        results: results.map(NamedResource.fromJson).toList(),
      );
    }
    throw FormatException('Invalid pokemon list', json);
  }

  @override
  List<Object?> get props => [count, hasNext, results];
}
