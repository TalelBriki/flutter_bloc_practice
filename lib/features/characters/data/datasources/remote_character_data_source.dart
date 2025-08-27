import '../models/character_model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character_model.dart';

class RemoteCharacterDataSource {
  final String baseUrl = 'https://hp-api.onrender.com/api/characters';

  Future<List<CharacterModel>> fetchCharacters() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      // Decode JSON array
      final List<dynamic> data = jsonDecode(response.body);

      // Map each JSON object to CharacterModel
      final characters = data.map((json) => CharacterModel.fromJson(json)).toList();

      return characters;
    } else {
      // Handle errors
      throw Exception('Failed to load characters: ${response.statusCode}');
    }
  }
}
