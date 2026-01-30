import 'dart:convert';
import 'package:http/http.dart' as http;

class MongoService {
  // 10.0.2.2 — это IP твоего компьютера для эмулятора Android
  static const String baseUrl = "http://10.0.2.2:3000";

  static Future<void> connect() async {
    print("🚀 Flutter работает через JS Backend");
  }

  // Получение новостей (NewsScreen)
  static Future<List<Map<String, dynamic>>> getNews() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/news'));
      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(json.decode(response.body));
      }
    } catch (e) {
      print("Ошибка getNews: $e");
    }
    return [];
  }

  // Получение игроков (StatsScreen)
  static Future<List<Map<String, dynamic>>> getPlayers() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/players'));
      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(json.decode(response.body));
      }
    } catch (e) {
      print("Ошибка getPlayers: $e");
    }
    return [];
  }

  // Получение команд (TableScreen)
  static Future<List<Map<String, dynamic>>> getTeams() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/teams'));
      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(json.decode(response.body));
      }
    } catch (e) {
      print("Ошибка getTeams: $e");
    }
    return [];
  }

  // Получение матчей (MatchesScreen)
  static Future<List<Map<String, dynamic>>> getMatches() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/matches'));
      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(json.decode(response.body));
      }
    } catch (e) {
      print("Ошибка getMatches: $e");
    }
    return [];
  }
}