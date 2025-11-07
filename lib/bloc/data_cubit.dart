import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/data_repository.dart';
import 'data_state.dart';

class DataCubit extends Cubit<DataState> {
  final DataRepository repository;

  DataCubit(this.repository) : super(DataInitial());

  Future<void> loadData() async {
    try {
      emit(DataLoading());
      final data = await repository.fetchData();
      emit(DataLoaded(data));
    } catch (e) {
      emit(DataError(e.toString()));
    }
  }
}
