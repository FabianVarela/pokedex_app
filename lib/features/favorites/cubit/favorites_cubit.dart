import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

part 'favorites_state.dart';

/// The favorite Pokémon, kept on the device and watched for changes.
class FavoritesCubit extends Cubit<FavoritesState> {
  new({required this._repository}) : super(const FavoritesState());

  final FavoritesRepository _repository;
  StreamSubscription<Either<Failure, List<PokemonSummary>>>? _subscription;

  /// Starts watching the favorites.
  void watch() {
    unawaited(_subscription?.cancel());
    _subscription = _repository.watchFavorites().listen(_onFavorites);
  }

  /// Adds [pokemon] to the favorites, or removes it if it already is one.
  Future<void> toggle(PokemonSummary pokemon) async {
    final result = await _repository.setFavorite(
      pokemon,
      isFavorite: !state.isFavorite(pokemon.id),
    );

    if (isClosed) return;
    if (result case Left(value: final failure)) {
      emit(_withToggleFailure(failure));
      emit(_withToggleFailure(null));
    }
  }

  void _onFavorites(Either<Failure, List<PokemonSummary>> result) {
    emit(switch (result) {
      Right(value: final favorites) => FavoritesState(
        status: .success,
        favorites: favorites,
      ),
      Left() => FavoritesState(status: .failure, favorites: state.favorites),
    });
  }

  FavoritesState _withToggleFailure(Failure? failure) {
    return FavoritesState(
      status: state.status,
      favorites: state.favorites,
      toggleFailure: failure,
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    await super.close();
  }
}
