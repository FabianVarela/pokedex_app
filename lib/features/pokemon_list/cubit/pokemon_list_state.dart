part of 'pokemon_list_cubit.dart';

enum PokemonListStatus { initial, loading, success, failure }

/// The Pokémon list as it is loaded page by page.
///
/// The items outlive every other field: a page that fails to load, or a
/// refresh that fails while offline, never hides what is already shown.
final class const PokemonListState({
  final PokemonListStatus status = .initial,
  final List<PokemonSummary> items = const [],
  final bool hasMore = true,
  final bool isLoadingMore = false,
  final Failure? failure,
  final Failure? loadMoreFailure,
  final Failure? refreshFailure,
}) extends Equatable {
  bool get isShowingStoredData => refreshFailure != null;

  PokemonListState copyWith({
    PokemonListStatus? status,
    List<PokemonSummary>? items,
    bool? hasMore,
    bool? isLoadingMore,
    Failure? Function()? failure,
    Failure? Function()? loadMoreFailure,
    Failure? Function()? refreshFailure,
  }) {
    return PokemonListState(
      status: status ?? this.status,
      items: items ?? this.items,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      failure: failure != null ? failure() : this.failure,
      loadMoreFailure: loadMoreFailure != null
          ? loadMoreFailure()
          : this.loadMoreFailure,
      refreshFailure: refreshFailure != null
          ? refreshFailure()
          : this.refreshFailure,
    );
  }

  @override
  List<Object?> get props => [
    status,
    items,
    hasMore,
    isLoadingMore,
    failure,
    loadMoreFailure,
    refreshFailure,
  ];
}
