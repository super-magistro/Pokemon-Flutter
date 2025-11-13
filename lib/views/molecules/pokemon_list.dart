import 'package:flutter/material.dart';
import '../atoms/pokemon_card.dart';

class PokemonList extends StatelessWidget {
  final List<Map<String, dynamic>> pokemons; // ✅ on corrige le type ici

  const PokemonList({super.key, required this.pokemons});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemCount: pokemons.length,
      itemBuilder: (context, index) {
        final pokemon = pokemons[index];
        return PokemonCard(pokemon: pokemon); // ✅ on passe la map complète
      },
    );
  }
}
