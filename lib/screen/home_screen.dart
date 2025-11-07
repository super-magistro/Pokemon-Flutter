import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/data_cubit.dart';
import '../bloc/data_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bloc + HTTP')),
      body: Center(
        child: BlocBuilder<DataCubit, DataState>(
          builder: (context, state) {
            if (state is DataInitial) {
              return ElevatedButton(
                onPressed: () => context.read<DataCubit>().loadData(),
                child: const Text('Charger les données'),
              );
            } else if (state is DataLoading) {
              return const CircularProgressIndicator();
            } else if (state is DataLoaded) {
              return Text('Résultat : ${state.data}');
            } else if (state is DataError) {
              return Text('Erreur : ${state.message}');
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
