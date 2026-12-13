part of 'search_cubit.dart';

enum SearchStatus { idle, loading, success, failure }

final class const SearchState({
  final SearchStatus status = .idle,
  final String query = '',
  final List<PokemonSummary> results = const [],
  final Failure? failure,
}) extends Equatable {
  @override
  List<Object?> get props => [status, query, results, failure];
}
