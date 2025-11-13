// lib/views/widgets/combat_list.dart
import 'package:flutter/material.dart';
import '../../models/combat.dart';

class CombatList extends StatelessWidget {
  final List<Combat> combats;

  const CombatList({super.key, required this.combats});

  @override
  Widget build(BuildContext context) {
    if (combats.isEmpty) {
      return const Center(child: Text('Aucun combat pour l’instant.'));
    }

    return ListView.builder(
      itemCount: combats.length,
      itemBuilder: (context, index) {
        final combat = combats[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: ListTile(
            leading: const Icon(Icons.catching_pokemon, color: Colors.redAccent),
            title: Text('${combat.pokemon1} vs ${combat.pokemon2}'),
            subtitle: Text('🏆 Gagnant : ${combat.winner}'),
          ),
        );
      },
    );
  }
}
