import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/anime.dart';

class AnimeService {
  static const String baseUrl = 'https://listanime-umber.vercel.app/api';

  static Future<List<Anime>> getAllAnimes() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/listanimes'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((anime) => Anime.fromJson(anime)).toList();
      } else {
        throw Exception('Error al cargar los animes');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<List<Anime>> searchAnimes(String name) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/search/$name'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((anime) => Anime.fromJson(anime)).toList();
      } else if (response.statusCode == 404) {
        return [];
      } else {
        throw Exception('Error en la búsqueda');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
