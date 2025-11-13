import 'package:equatable/equatable.dart';

class DataState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DataInitial extends DataState {}

class DataLoading extends DataState {}

class DataLoaded extends DataState {
  final List<Map<String, dynamic>> pokemons; // <-- ici
  final List<String> types;

  DataLoaded({required this.pokemons, required this.types});

  @override
  List<Object?> get props => [pokemons, types];
}

class DataError extends DataState {
  final String message;

  DataError(this.message);

  @override
  List<Object?> get props => [message];
}
