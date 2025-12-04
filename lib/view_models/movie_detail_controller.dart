import 'package:get/get.dart';
import 'package:flutter_mvvm/data/repositories/movie_repository.dart';
import 'package:flutter_mvvm/models/movie_detail_model.dart';

class MovieDetailController extends GetxController {
  final MovieRepository _repository;

  MovieDetailController({required MovieRepository repository})
    : _repository = repository;

  var isLoading = true.obs;
  var movieDetail = Rxn<MovieDetail>();
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();

    final String imdbID = Get.arguments;
    fetchDetail(imdbID);
  }

  void fetchDetail(String id) async {
    try {
      isLoading(true);

      final result = await _repository.getMovieDetail(id);
      movieDetail.value = result;
    } catch (e) {
      errorMessage('$e');
    } finally {
      isLoading(false);
    }
  }
}
