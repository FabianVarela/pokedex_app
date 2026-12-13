part of 'favorites_cubit.dart';

enum FavoritesStatus { loading, success, failure }

final class const FavoritesState({
  final FavoritesStatus status = .loading,
  final List<PokemonSummary> favorites = const [],
  final Failure? toggleFailure,
}) extends Equatable {
  bool isFavorite(int id) => favorites.any((pokemon) => pokemon.id == id);

  @override
  List<Object?> get props => [status, favorites, toggleFailure];
}
