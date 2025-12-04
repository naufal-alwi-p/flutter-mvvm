import 'package:get/get.dart';
import 'package:flutter_mvvm/models/movie_model.dart';
import 'package:flutter_mvvm/data/repositories/movie_repository.dart';

class MovieController extends GetxController {
  final MovieRepository _repository;

  MovieController({required MovieRepository repository})
    : _repository = repository;
  
  // State
  var movieList = <Movie>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  void searchMovies(String query) async {
    if (query.isEmpty) return;

    try {
      isLoading(true);
      errorMessage('');

      final movies = await _repository.fetchMovies(query);

      if (movies.isNotEmpty) {
        movieList.value = movies;
      } else {
        movieList.clear();
        errorMessage('Film tidak ditemukan');
      }
    } catch (e) {
      errorMessage('Terjadi kesalahan: $e');
    } finally {
      isLoading(false);
    }
  }
}
