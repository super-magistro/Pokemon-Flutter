import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/data_cubit.dart';
import '../../bloc/data_state.dart';
import '../molecules/pokemon_list.dart'; // <-- vérifie que ce chemin correspond bien à ton arborescence

class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  String? selectedType;

  @override
  void initState() {
    super.initState();
    context.read<DataCubit>().loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokédex')),
      body: BlocBuilder<DataCubit, DataState>(
        builder: (context, state) {
          if (state is DataLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DataError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<DataCubit>().loadData(),
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          if (state is DataLoaded) {
            final pokemons = state.pokemons;
            final types = state.types;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: DropdownButton<String>(
                          hint: const Text('Filtrer par type'),
                          value: selectedType,
                          isExpanded: true,
                          items: types
                              .map((type) => DropdownMenuItem(
                            value: type,
                            child: Text(type[0].toUpperCase() + type.substring(1)),
                          ))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedType = value;
                            });
                            if (value != null) {
                              context.read<DataCubit>().filterByType(value);
                            } else {
                              context.read<DataCubit>().resetFilter();
                            }
                          },
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            selectedType = null;
                          });
                          context.read<DataCubit>().resetFilter();
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PokemonList(pokemons: pokemons), // ✅ ici c’est bien une List<Map<String, dynamic>>
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
