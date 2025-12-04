import 'package:flutter_mvvm/models/movie_model.dart';
import 'package:flutter_mvvm/data/services/omdb_sevice.dart';
import 'package:flutter_mvvm/models/movie_detail_model.dart';

class MovieRepository {
  final OmdbService _omdbService;

  // Dependency Injection: Repository butuh Service
  MovieRepository({required OmdbService omdbService}) 
      : _omdbService = omdbService;

  Future<List<Movie>> fetchMovies(String query) async {
    try {
      // 1. Panggil data mentah dari Service
      final rawData = await _omdbService.getMovies(query);
      
      // 2. Konversi (Mapping) data mentah ke Model
      return rawData.map((json) => Movie.fromJson(json)).toList();
    } catch (e) {
      // Di sini bisa handle error logging khusus repository
      rethrow;
    }
  }

  Future<MovieDetail> getMovieDetail(String id) async {
    try {
      final json = await _omdbService.getMovieDetail(id);
      return MovieDetail.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}
