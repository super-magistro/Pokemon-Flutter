import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/data_repository.dart';
import 'data_state.dart';

class DataCubit extends Cubit<DataState> {
  final DataRepository repository;

  List<Map<String, dynamic>> allPokemons = [];
  List<String> types = [];

  DataCubit(this.repository) : super(DataInitial());

  Future<void> loadData() async {
    emit(DataLoading());
    try {
      allPokemons = await repository.fetchPokemonList();
      types = await repository.fetchTypes();
      emit(DataLoaded(pokemons: allPokemons, types: types));
    } catch (e) {
      emit(DataError('Erreur chargement: $e'));
    }
  }

  Future<void> filterByType(String type) async {
    emit(DataLoading());
    try {
      final pokemons = await repository.fetchPokemonsByType(type);
      emit(DataLoaded(pokemons: pokemons, types: types));
    } catch (e) {
      emit(DataError('Erreur filtrage: $e'));
    }
  }

  void resetFilter() {
    emit(DataLoaded(pokemons: allPokemons, types: types));
  }
}
