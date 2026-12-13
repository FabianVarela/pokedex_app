import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

part 'pokemon_list_state.dart';

/// Loads the Pokémon list page by page, showing what is stored first.
///
/// Each page comes from [PokemonRepository.getPage], which may emit twice:
/// the stored page and then the remote one. Both replace the same slice of
/// the list, so a page refreshed late never duplicates or reorders items.
class PokemonListCubit extends Cubit<PokemonListState> {
  new({required this._repository, this._pageSize = 30})
    : super(const PokemonListState());

  final PokemonRepository _repository;
  final int _pageSize;

  int _generation = 0;

  /// Loads the first page, unless it is already loaded or loading.
  Future<void> load() async {
    if (state.status == .loading || state.status == .success) return;
    _generation++;

    emit(state.copyWith(status: .loading, failure: () => null));
    await _fetchPage(0, forceRefresh: false);
  }

  /// Reloads the list from the API, keeping the items on screen meanwhile.
  ///
  /// The future completes when the refresh ends, for a pull to refresh.
  Future<void> refresh() async {
    _generation++;
    if (state.items.isEmpty) {
      emit(state.copyWith(status: .loading, failure: () => null));
    }
    await _fetchPage(0, forceRefresh: true);
  }

  /// Loads the next page, if there is one and nothing else is loading.
  Future<void> loadMore() async {
    if (state.status != .success || !state.hasMore || state.isLoadingMore) {
      return;
    }

    emit(state.copyWith(isLoadingMore: true, loadMoreFailure: () => null));
    await _fetchPage(_pageCount, forceRefresh: false);

    if (!isClosed && state.isLoadingMore) {
      emit(state.copyWith(isLoadingMore: false));
    }
  }

  int get _pageCount => (state.items.length / _pageSize).ceil();

  Future<void> _fetchPage(int pageIndex, {required bool forceRefresh}) async {
    final generation = _generation;
    var hasPage = false;

    final pages = _repository.getPage(
      offset: pageIndex * _pageSize,
      limit: _pageSize,
      forceRefresh: forceRefresh,
    );

    await for (final result in pages) {
      if (isClosed || generation != _generation) return;
      switch (result) {
        case Right(value: final page):
          hasPage = true;
          emit(_withPage(pageIndex, page, isRefresh: forceRefresh));
        case Left(value: final failure):
          emit(_withFailure(pageIndex, failure, hasPage: hasPage));
      }
    }
  }

  PokemonListState _withPage(
    int pageIndex,
    PokemonPage page, {
    required bool isRefresh,
  }) {
    final start = pageIndex * _pageSize;
    final kept = isRefresh ? const <PokemonSummary>[] : state.items;
    final isLastPage = start + _pageSize >= kept.length;

    return state.copyWith(
      status: .success,
      items: [
        ...kept.take(start),
        ...page.items,
        ...kept.skip(start + _pageSize),
      ],
      hasMore: isLastPage ? page.hasMore : state.hasMore,
      isLoadingMore: false,
      failure: () => null,
      refreshFailure: () => null,
    );
  }

  PokemonListState _withFailure(
    int pageIndex,
    Failure failure, {
    required bool hasPage,
  }) {
    if (hasPage || (pageIndex == 0 && state.items.isNotEmpty)) {
      return state.copyWith(
        status: .success,
        isLoadingMore: false,
        refreshFailure: () => failure,
      );
    }

    if (pageIndex == 0) {
      return state.copyWith(status: .failure, failure: () => failure);
    }
    return state.copyWith(isLoadingMore: false, loadMoreFailure: () => failure);
  }
}
