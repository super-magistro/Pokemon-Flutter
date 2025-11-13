import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/combat_cubit.dart';
import '../../bloc/data_cubit.dart';
import '../../bloc/data_state.dart';
import '../../bloc/combat_cubit.dart';
import '../../models/combat.dart';

class CombatScreen extends StatefulWidget {
  const CombatScreen({super.key});

  @override
  State<CombatScreen> createState() => _CombatScreenState();
}

class _CombatScreenState extends State<CombatScreen> {
  String? selectedPokemon1;
  String? selectedPokemon2;
  List<Map<String, dynamic>> pokemons = [];

  @override
  void initState() {
    super.initState();
    // On attend que les pokémons soient chargés depuis DataCubit
    final dataState = context.read<DataCubit>().state;
    if (dataState is DataLoaded) {
      pokemons = dataState.pokemons;
    }
  }

  void _launchBattle() {
    if (selectedPokemon1 == null || selectedPokemon2 == null) return;

    final random = Random();
    final winner = random.nextBool() ? selectedPokemon1! : selectedPokemon2!;

    final combat = Combat(
      pokemon1: selectedPokemon1!,
      pokemon2: selectedPokemon2!,
      winner: winner,
    );

    context.read<CombatCubit>().addCombat(combat);

    Navigator.pop(context); // ferme la popup
  }

  void _showBattlePopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nouveau combat'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButton<String>(
              value: selectedPokemon1,
              hint: const Text('Choisir le 1er Pokémon'),
              isExpanded: true,
              items: pokemons
                  .map((p) => DropdownMenuItem<String>(
                value: p['name'] as String,
                child: Text(p['name']),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedPokemon1 = value;
                });
              },
            ),
            const SizedBox(height: 12),
            DropdownButton<String>(
              value: selectedPokemon2,
              hint: const Text('Choisir le 2e Pokémon'),
              isExpanded: true,
              items: pokemons
                  .map((p) => DropdownMenuItem<String>(
                value: p['name'] as String,
                child: Text(p['name']),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedPokemon2 = value;
                });
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: _launchBattle,
            child: const Text('Combattre'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Combats Pokémon'),
      ),
      body: BlocBuilder<CombatCubit, List<Combat>>(
        builder: (context, combats) {
          if (combats.isEmpty) {
            return const Center(child: Text('Aucun combat pour le moment.'));
          }

          return ListView.builder(
            itemCount: combats.length,
            itemBuilder: (context, index) {
              final combat = combats[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: ListTile(
                  title: Text('${combat.pokemon1} ⚔️ ${combat.pokemon2}'),
                  subtitle: Text('Gagnant : ${combat.winner}'),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showBattlePopup(context),
        child: const Icon(Icons.sports_martial_arts),
      ),
    );
  }
}
