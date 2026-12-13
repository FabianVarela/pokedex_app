import 'package:bloc/bloc.dart';

enum ListFilter { all, favorites }

/// Whether the list shows every Pokémon or only the favorites.
class ListFilterCubit extends Cubit<ListFilter> {
  new() : super(.all);

  void select(ListFilter filter) => emit(filter);
}
