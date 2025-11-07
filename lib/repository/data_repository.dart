import 'dart:convert';
import 'package:http/http.dart' as http;

class DataRepository {
  Future<String> fetchData() async {
    final url = Uri.parse('https://ns-csuire01-rockband-static.labs.iut-larochelle.fr/api/token');
    final response = await http.get(url);

    if (response.statusCode== 200) {
      final jsonData = jsonDecode(response.body);
      return jsonData['token']; // on renvoie juste le token obtenue par l'api
    } else {
      throw Exception('Erreur de chargement des données');
    }
  }
}
