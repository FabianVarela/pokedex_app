import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

part 'pokemon_detail_state.dart';

/// Loads the detail of the Pokémon `id`, showing what is stored first.
class PokemonDetailCubit extends Cubit<PokemonDetailState> {
  new({required this._repository, required this._id})
    : super(const PokemonDetailState());

  final PokemonRepository _repository;
  final int _id;

  int _generation = 0;

  Future<void> load() => _fetch(forceRefresh: false);

  /// Asks the API again, keeping the detail on screen meanwhile.
  Future<void> refresh() => _fetch(forceRefresh: true);

  Future<void> _fetch({required bool forceRefresh}) async {
    final generation = ++_generation;
    if (state.detail == null) {
      emit(const PokemonDetailState(status: .loading));
    }

    final details = _repository.getDetail(id: _id, forceRefresh: forceRefresh);
    await for (final result in details) {
      if (isClosed || generation != _generation) return;
      emit(_reduce(result));
    }
  }

  PokemonDetailState _reduce(Either<Failure, PokemonDetail> result) {
    return switch (result) {
      Right(value: final detail) => PokemonDetailState(
        status: .success,
        detail: detail,
      ),
      Left(value: final failure) when state.detail != null =>
        PokemonDetailState(
          status: .success,
          detail: state.detail,
          refreshFailure: failure,
        ),
      Left(value: final failure) => PokemonDetailState(
        status: .failure,
        failure: failure,
      ),
    };
  }
}
