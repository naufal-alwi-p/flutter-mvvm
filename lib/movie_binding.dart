import 'package:get/get.dart';
import 'package:flutter_mvvm/data/services/omdb_sevice.dart';
import 'package:flutter_mvvm/data/repositories/movie_repository.dart';
import 'package:flutter_mvvm/view_models/movie_controller.dart';

class MovieBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OmdbService());

    Get.lazyPut(() => MovieRepository(omdbService: Get.find()));

    Get.lazyPut(() => MovieController(repository: Get.find()));
  }
}
