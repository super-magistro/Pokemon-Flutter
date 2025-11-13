import 'dart:convert';
import 'package:http/http.dart' as http;

class DataRepository {
  /// Récupère la liste complète des Pokémon
  Future<List<Map<String, dynamic>>> fetchPokemonList() async {
    final url = Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=10000');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      return results.map<Map<String, dynamic>>((p) {
        final name = p['name'] as String;
        final url = p['url'] as String;
        // extrait l’ID depuis l’URL (ex: "https://pokeapi.co/api/v2/pokemon/25/")
        final id = url.split('/')[url.split('/').length - 2];
        final imageUrl = 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

        return {
          'name': name,
          'id': id,
          'image': imageUrl,
        };
      }).toList();
    } else {
      throw Exception('Erreur de chargement des pokémons');
    }
  }

  /// Récupère tous les types disponibles
  Future<List<String>> fetchTypes() async {
    final response = await http.get(Uri.parse('https://pokeapi.co/api/v2/type/'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return (data['results'] as List).map((t) => t['name'] as String).toList();
    } else {
      throw Exception('Erreur fetch types');
    }
  }

  /// Récupère tous les pokémons d’un type donné
  Future<List<Map<String, dynamic>>> fetchPokemonsByType(String type) async {
    final url = Uri.parse('https://pokeapi.co/api/v2/type/$type/');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final pokemonsList = data['pokemon'] as List?;
      if (pokemonsList == null) return [];

      return pokemonsList.map<Map<String, dynamic>>((p) {
        final name = p['pokemon']['name'] as String;
        final url = p['pokemon']['url'] as String;
        final id = url.split('/')[url.split('/').length - 2];
        final imageUrl = 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

        return {
          'name': name,
          'id': id,
          'image': imageUrl,
        };
      }).toList();
    } else {
      throw Exception('Erreur fetch pokémons par type : ${response.statusCode}');
    }
  }
}
