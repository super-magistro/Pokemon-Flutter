import 'package:flutter/material.dart';

class PokemonCard extends StatelessWidget {
  final Map<String, dynamic> pokemon;

  const PokemonCard({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final name = pokemon['name'] ?? 'Inconnu';
    final imageUrl = pokemon['image'] ??
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/0.png';

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(imageUrl, height: 80, width: 80, fit: BoxFit.contain),
          const SizedBox(height: 8),
          Text(
            name[0].toUpperCase() + name.substring(1),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
