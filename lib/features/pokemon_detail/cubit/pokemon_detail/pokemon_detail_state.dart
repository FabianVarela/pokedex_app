part of 'pokemon_detail_cubit.dart';

enum PokemonDetailStatus { initial, loading, success, failure }

final class const PokemonDetailState({
  final PokemonDetailStatus status = .initial,
  final PokemonDetail? detail,
  final Failure? failure,
  final Failure? refreshFailure,
}) extends Equatable {
  bool get isShowingStoredData => refreshFailure != null;

  @override
  List<Object?> get props => [status, detail, failure, refreshFailure];
}
