import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class OmdbService {
  final String baseUrl = dotenv.env['BASE_URL']!;
  final String apiKey = dotenv.env['API_KEY']!;

  // Mengembalikan List dynamic (JSON mentah) atau melempar Exception
  Future<List<dynamic>> getMovies(String query) async {
    final response = await http.get(
      Uri.parse('$baseUrl?s=$query&apikey=$apiKey'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      
      if (data['Response'] == "True") {
        return data['Search']; // Mengembalikan List of JSON objects
      } else {
        return []; // Film tidak ditemukan
      }
    } else {
      throw Exception('Gagal koneksi ke server');
    }
  }

  Future<Map<String, dynamic>> getMovieDetail(String imdbID) async {
    final response = await http.get(
      Uri.parse('$baseUrl?i=$imdbID&apikey=$apiKey')
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Gagal koneksi ke server');
    }
  }
}
