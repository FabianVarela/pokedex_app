import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

part 'search_state.dart';

/// Searches by name or number among the stored Pokémon.
class SearchCubit extends Cubit<SearchState> {
  new({required this._repository}) : super(const SearchState());

  final PokemonRepository _repository;

  /// Searches [query]; an empty one clears the search.
  ///
  /// A result that arrives after the query changed is dropped, so fast
  /// typing never shows the results of an older query.
  Future<void> search(String query) async {
    final term = query.trim();
    if (term.isEmpty) {
      emit(const SearchState());
      return;
    }
    emit(SearchState(status: .loading, query: term, results: state.results));

    final result = await _repository.searchStored(term);
    if (isClosed || state.query != term) return;

    emit(switch (result) {
      Right(value: final results) => SearchState(
        status: .success,
        query: term,
        results: results,
      ),
      Left(value: final failure) => SearchState(
        status: .failure,
        query: term,
        failure: failure,
      ),
    });
  }
}
