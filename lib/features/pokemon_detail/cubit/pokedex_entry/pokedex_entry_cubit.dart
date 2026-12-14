import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokedex_domain/pokedex_domain.dart';

part 'pokedex_entry_state.dart';

/// Loads what the Pokédex tells about the Pokémon `id`, in the language of
/// the app, showing what is stored first.
class PokedexEntryCubit extends Cubit<PokedexEntryState> {
  new({required this._repository, required this._id})
    : super(const PokedexEntryState());

  final PokedexEntryRepository _repository;
  final int _id;

  int _generation = 0;

  /// Loads the entry in [languageCode], unless it is already loading or
  /// shown in it.
  Future<void> load({required String languageCode}) async {
    if (languageCode == state.languageCode && state.status != .failure) return;
    await _fetch(languageCode);
  }

  /// Tries again in the same language, after a failure.
  Future<void> retry() async {
    final languageCode = state.languageCode;
    if (languageCode == null || state.status != .failure) return;
    await _fetch(languageCode);
  }

  Future<void> _fetch(String languageCode) async {
    final generation = ++_generation;
    emit(
      PokedexEntryState(
        status: .loading,
        languageCode: languageCode,
        entry: state.entry,
      ),
    );

    final entries = _repository.getEntry(id: _id, languageCode: languageCode);
    await for (final result in entries) {
      if (isClosed || generation != _generation) return;
      emit(_reduce(result));
    }
  }

  PokedexEntryState _reduce(Either<Failure, PokedexEntry> result) {
    return switch (result) {
      Right(value: final entry) => PokedexEntryState(
        status: .success,
        languageCode: state.languageCode,
        entry: entry,
      ),
      Left() when state.entry != null => PokedexEntryState(
        status: .success,
        languageCode: state.languageCode,
        entry: state.entry,
      ),
      Left() => PokedexEntryState(
        status: .failure,
        languageCode: state.languageCode,
      ),
    };
  }
}
